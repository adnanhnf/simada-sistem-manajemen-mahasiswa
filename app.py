# app.py  –  Entry point Streamlit
# Jalankan: streamlit run app.py

import streamlit as st

# ── Konfigurasi halaman ───────────────────────────────────
st.set_page_config(
    page_title="SIMADA – Sistem Manajemen Data Mahasiswa",
    page_icon="🎓",
    layout="wide",
    initial_sidebar_state="expanded",
)

# ── Custom CSS ────────────────────────────────────────────
st.markdown(
    """
    <style>
    /* Import Google Fonts */
    @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=Space+Grotesk:wght@500;700&display=swap');

    html, body, [class*="css"] {
        font-family: 'Plus Jakarta Sans', sans-serif;
    }

    /* Sidebar */
    section[data-testid="stSidebar"] {
        background: linear-gradient(160deg, #0f172a 0%, #1e3a5f 100%);
    }
    section[data-testid="stSidebar"] * { color: #e2e8f0 !important; }
    section[data-testid="stSidebar"] .stButton > button {
        width: 100%;
        background: rgba(255,255,255,0.08);
        color: #e2e8f0 !important;
        border: 1px solid rgba(255,255,255,0.12);
        border-radius: 10px;
        margin-bottom: 4px;
        transition: all .2s;
    }
    section[data-testid="stSidebar"] .stButton > button:hover {
        background: rgba(99,179,237,0.25);
        border-color: #63b3ed;
    }

    /* Metric cards */
    [data-testid="metric-container"] {
        background: #f8fafc;
        border: 1px solid #e2e8f0;
        border-radius: 14px;
        padding: 16px 20px;
        box-shadow: 0 1px 4px rgba(0,0,0,0.06);
    }

    /* Tombol utama */
    .stButton > button[kind="primary"] {
        background: linear-gradient(135deg, #1e3a5f, #2563eb);
        border: none;
        border-radius: 10px;
        font-weight: 600;
        letter-spacing: .3px;
    }
    .stButton > button[kind="primary"]:hover {
        background: linear-gradient(135deg, #2563eb, #1e3a5f);
        box-shadow: 0 4px 14px rgba(37,99,235,0.4);
    }

    /* Status badge helper */
    .badge {
        display: inline-block;
        padding: 2px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
    }
    .badge-aktif  { background:#dcfce7; color:#166534; }
    .badge-cuti   { background:#fef9c3; color:#854d0e; }
    .badge-lulus  { background:#dbeafe; color:#1e40af; }
    .badge-do     { background:#fee2e2; color:#991b1b; }

    /* Judul halaman */
    h1 { font-family: 'Space Grotesk', sans-serif; font-weight:700; color:#0f172a; }
    h2, h3 { font-family: 'Space Grotesk', sans-serif; font-weight:600; color:#1e3a5f; }

    /* Login card */
    .login-card {
        max-width: 420px;
        margin: 60px auto 0;
        background: #ffffff;
        border-radius: 20px;
        padding: 40px 36px;
        box-shadow: 0 8px 40px rgba(0,0,0,0.12);
    }
    </style>
    """,
    unsafe_allow_html=True,
)

# ── Import pages ──────────────────────────────────────────
from pages_app import login_page, dashboard_page, mahasiswa_page

# ── Router sederhana berbasis session_state ───────────────
if not st.session_state.get("logged_in"):
    login_page.show()
else:
    # Sidebar navigasi
    with st.sidebar:
        st.markdown(
            """
            <div style='text-align:center; padding: 12px 0 24px;'>
                <div style='font-size:48px;'>🎓</div>
                <div style='font-family:"Space Grotesk",sans-serif;
                            font-size:18px; font-weight:700;
                            color:#93c5fd; letter-spacing:1px;'>SIMADA</div>
                <div style='font-size:11px; color:#94a3b8; margin-top:2px;'>
                    Sistem Manajemen Data Mahasiswa
                </div>
            </div>
            """,
            unsafe_allow_html=True,
        )

        st.markdown(
            f"<div style='text-align:center; font-size:13px; color:#94a3b8;"
            f"margin-bottom:16px;'>👤 {st.session_state.get('nama_lengkap','Admin')}</div>",
            unsafe_allow_html=True,
        )
        st.divider()

        if "page" not in st.session_state:
            st.session_state["page"] = "Dashboard"

        if st.button("📊  Dashboard",    use_container_width=True):
            st.session_state["page"] = "Dashboard"
        if st.button("🎓  Data Mahasiswa", use_container_width=True):
            st.session_state["page"] = "Mahasiswa"

        st.divider()
        if st.button("🚪  Logout", use_container_width=True):
            from utils.auth import logout
            logout()

    # Render halaman aktif
    page = st.session_state.get("page", "Dashboard")
    if page == "Dashboard":
        dashboard_page.show()
    elif page == "Mahasiswa":
        mahasiswa_page.show()
