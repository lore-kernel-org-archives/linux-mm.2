Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE368606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PP4PtOSm
Received: by kanga.kvack.org (Postfix)
	id 873876B05C4; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FD4E6B05C5; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 676C26B05C6; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 325646B05C4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AA6C840836
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:26 +0000 (UTC)
X-FDA: 85547571732.27.AD486F7
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf14.hostedemail.com (Postfix) with ESMTP id E83B4100012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:24 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PP4PtOSm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3D7chawgKCGQFOCVNCEMIQQING.EQONKPWZ-OOMXCEM.QTI@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3D7chawgKCGQFOCVNCEMIQQING.EQONKPWZ-OOMXCEM.QTI@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371665;
	b=1qegHWju6w/Cf12l2SvwKpJNXRJua6WXvSjR3L6VKmKvsjiuHF9LUWLHDuJwjGa1RQH6s0
	7xdo2JtzL3Wp1q6nIDgFwgw97GVMXHtMJr8YlGbfNzQEGtIlXuLs9cVDV7cJqc6r2AVkSN
	siZSAYx4cTd+CdKn4QkaGijnJWH9IGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
	b=IvysVrbY9+kYbD4TdaBjDeDrm74sbKD/XnBoWxNyK1BV1zbjc4ZfQRI/ZWs1TtYbGDAFN+
	+TJ36spEEM/QLD4RBtFzrZuyIH9KPZXTiq3KrPU7y0htUcAzA3Skzjbh9wxthyTzBjH8VW
	aFIX4fe9Yn1hzFZ1VAAXAUl23tHyghQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PP4PtOSm;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf14.hostedemail.com: domain of 3D7chawgKCGQFOCVNCEMIQQING.EQONKPWZ-OOMXCEM.QTI@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3D7chawgKCGQFOCVNCEMIQQING.EQONKPWZ-OOMXCEM.QTI@flex--dmatlack.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-863475627f7so1340113a34.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371664; x=1797976464; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=PP4PtOSmPp6F3uf2x+XotWdVyxRdpd6dBviWkVYZrtG0+KtE+O2lDufxLilm5LzAz1
         a17xJUj1schNuq0F4/FamIxivCSYBkgRmAbF5RajFb5I2rpoUFxvlr/oGpafIaV6K+lE
         bM2Gzo2MSy9JB3dQorEaWBuSMbCl5jZJ3hr/yfoct6M42X/A3MWz3mZPBghXnT7/4MWg
         OZRtSN/7n8a8Kmni0h+GbEz3Odp4O47nUtcSiQfStKjDwOZfOCHeO00tfuoWLDM9vl1J
         UYceWRXV6OpjiaKZdwUtoIuV0hcmKzOR9VAFpjSff6xAzmpTSFjTT6YwZj2dJRLK6W9k
         BxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371664; x=1797976464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=GhoY5L3XySFnSD2wpO2GROlgIdmuIdSClNKouOHYcMDbQoV3C3J4gANTbJ8F2wApDW
         Q1MO2ftKfshQP6yyjdWBfJzPuGcaw7NTK8nC4L4Z/G0US5LFm+H214AtVnbrkdz/8NeU
         GeDiAu2XP6LYY4apOcuaH0+2PoYoidcbL8JMxVaviSjlRdbtBUphL3gikscz87HxbWII
         apgtdlT6NvBZfNhboDnjzD344RvIBin/wtOaBdKhKwIqaT3qdRfscD27Uhd5ayc3cQt9
         YrrFOEvuUwD7pQAib2MsfrLiD6WUNMlYcWvOKbj+97VLhaW+TpTH6fiIMnPJ9JIWG7Ko
         giwQ==
X-Forwarded-Encrypted: i=1; AL+hErF4zuT1tWuzsYUwhZ7LUObN0cCjpvr1s6fi2KWQuLayn9bGIh85Ih7VXuDoXzL9ej0dsYVt3wb2tA==@kvack.org
X-Gm-Message-State: AB4q+uEmAfnu45BmLXTTv9Pu87bMSQul0SQTC1E7sI84JR31LhKc8Cg6
	cankTQUHkNI4sARLFJ+W7WTuyO85se/FW60LP4Wx0/LVqXfjFVCzfhQAtXBifmI3k/PI1riEqMq
	sMkwwrkxk3fB9Ig==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a299:20b0:71a:fb0f:810c with SMTP id 006d021491bc7-71ff543cfa8mr53038eaf.63.1797371663799;
 Tue, 15 Dec 2026 13:54:23 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:59 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-14-dmatlack@google.com>
Subject: [PATCH v3 13/20] PCI/TPH: Save TPH state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 9uoonowpk6ht5j1syeqo3ir7jmbs581i
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E83B4100012
X-HE-Tag: 1797371664-25154
X-HE-Meta: U2FsdGVkX18eK+VSV9hwQTI9UIP3EH2QoEcq1+4gHN0yNOvQEhUe+VRyZdFoWbWnZ4+CJYt5zIjZzrHF+lPYkrZ5if2QXE5Q8JiFKN/WHrGyHRpjrvpuMg3pcqy2PT6FT0mezPQn1IZ9fJx265hvqxdrX3iWRaJRFw9YTnnMvKZk8u05ZJACyjohXOuLvEXHdUCAchJCbebTPpn+CQ3uSPJkUtUsgZxZYnwtBbn66Esnt136gfQI6DMiwZrdtZW0GMbhPzAHo4cDw9kMNohddUphVXJzGOVAaJkXYRe4RRNmmANP7U1PHNqgEDd5f93Ej3JsEFDtMv65uFDkiWdctAeOJW+Tt0eASEd5TJFulB5BJDB0pvxUZIPLfFEI6jywlzi+3kiOBpTr8w6O2OMZiYANckIYX+T4MbRolcUDlp73wCWpICiNom1S5YGt3bZIGOcNQN04CsOBdpxDmc+UPDSrxGMBePo+gS/oiC2/AnBImY+x7tpKS57pbG1/c1LNcJCCbLgmWEkzuAcBt0LJ94BGun5ip9pP3h4M4NJLh2t9yT/5fRIQg6Gsj2hqisJ3Ism/GSdRjWr/sjAkthTlfHVJLCNYlc0EzP3i8phk+dVdl3sP0N0WJrnLoo+4nKNbLpwEl5pjxY0ToMSELeCpOLIz+eQXiYV4jN7xmKw2CBwnTxSUR6ObnsVz3ltbL4JSezailD2Dugj8Iuh2odKczx8XASK0bftM6TzD59wotMhvwfAkW3OW6oP9ECKHymaZb4KToNkgBWODJmB3jw7R2FtcBE/Is6PvkTQRq+Ev8aLFVgYdlMjldRiW1YAlQOYjpVrxVGL8SoBHrE/zF528E5frVt+zK2CNi1wjuRD/lM6GkL8HFI/22O1Fp2HKcliHoiFwtmJXaVCJR3mRAC2GrmXMUeYaLXy5F60tZdzct2XL4+NvR5QSGKgG27mWZyLAT4oQN7v01I/2q1T1TnD
 tOjO47Bw
 oy/ck+ATayp8bmJCZ19VRcknm2pDF/4nl2r0Wa3DnGa7cR+uyDSe2/sEXuQuyWPkukg0wIMv3Rnnt6juaIHN2zHo6cMzmBM5MWoXG/72Eq0v87tV0k+kbrGpyG0nFJTdaIDM9xHKJ23xPOz1+W3UE1yos4bSTMBBnPxo7RNgYG+KRg3absBbo+P0gOL2A2XDEldSD/i5j1Ob0aRcrE9bc09/OnfC0ztnPCPCPW8REplkGPcPBleaPxSCQ2qKIRgzUfxj2pr+LV1knClYGgC5qQdRunL+gPZZ8UFA083mmNLR4Opl0m1QoZWVj2V6e90DCwBLMTUZev/B7aujQv1iBkDMN4yDW9wEWsO9FTcNPLqOoIVASvM/hr+djuO0PWHLT/3hODz85QtigiIQ5NjK3Smibd6doH7iH8Cfox2TU+7ahL1jjDMERQLrVIrcbRntPFeJTaNA+/67zvH5up8h2O+ZRHcI9cbkNgFaBh6TJgL33fndnhdBNyipLE9KEJtKcdkF4L50/hPFhmygyVm8t8qqBEzrlJUHdiSnYXIdeoq+azr3pExum+G5QFNWx/ot19P6Pycs7RndcC6v8xWrWviObd+bcgyZ8DJQQiCVPsYfcT3f4mED/7RPf3jPsbMVuQtDcppf28oRi8kArDLnN4CVDX6GUl6j2QYEydE6s/0gWIJlVnfAOh8HGFKG0Ox7pKNSOA+ryChwOIx4wRiZNLqxGp9Ksa0hOOf20xw4gAMq+PApD+JnYrIUBB6JMFvxDQqbfK9xfqxcy0q9AMrdfYi7OqEFCzGFciSem3DRLFIu+YW39XWw7gVvxbowrlBEmO7NA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the TPH Control register and Steering Tag table through
the per-device saved config store instead of a private
pci_cap_saved_state buffer.

The Steering Tag table is variable length, so pci_tph_init() had to compute
a buffer size and both the save and restore loops had to walk that buffer
in step with configuration space. Reserve the table by offset instead so
that the loops can address the entries directly.

Reserve the registers in pci_reserve_tph_state(), called from
pci_tph_init(). pci_tph_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/tph.c | 47 ++++++++++++++++++-----------------------------
 1 file changed, 18 insertions(+), 29 deletions(-)

diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..12b513b3a353 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -441,10 +441,7 @@ EXPORT_SYMBOL(pcie_enable_tph);
 
 void pci_restore_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -452,29 +449,19 @@ void pci_restore_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Restore control register and all ST entries */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, *cap++);
-	st_entry = (u16 *)cap;
+	pci_saved_config_restore_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_write_config_word(pdev, pdev->tph_cap + offset,
-				      *st_entry++);
+		pci_saved_config_restore_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
 
 void pci_save_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -482,21 +469,14 @@ void pci_save_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Save control register */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, cap++);
+	pci_saved_config_save_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 
 	/* Save all ST entries in extended capability structure */
-	st_entry = (u16 *)cap;
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_read_config_word(pdev, pdev->tph_cap + offset,
-				     st_entry++);
+		pci_saved_config_save_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
@@ -508,16 +488,25 @@ void pci_no_tph(void)
 	pr_info("PCIe TPH is disabled\n");
 }
 
-void pci_tph_init(struct pci_dev *pdev)
+static void pci_reserve_tph_state(struct pci_dev *pdev)
 {
 	int num_entries;
-	u32 save_size;
 
+	pci_saved_config_reserve(pdev, pdev->tph_cap + PCI_TPH_CTRL,
+				 sizeof(u32));
+
+	num_entries = pcie_tph_get_st_table_size(pdev);
+	if (num_entries)
+		pci_saved_config_reserve(pdev,
+					 pdev->tph_cap + PCI_TPH_BASE_SIZEOF,
+					 num_entries * sizeof(u16));
+}
+
+void pci_tph_init(struct pci_dev *pdev)
+{
 	pdev->tph_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_TPH);
 	if (!pdev->tph_cap)
 		return;
 
-	num_entries = pcie_tph_get_st_table_size(pdev);
-	save_size = sizeof(u32) + num_entries * sizeof(u16);
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_TPH, save_size);
+	pci_reserve_tph_state(pdev);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


