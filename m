Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B1A0606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MwXOHTIl
Received: by kanga.kvack.org (Postfix)
	id 20C226B05BD; Tue, 15 Dec 2026 16:54:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16D936B05BF; Tue, 15 Dec 2026 16:54:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 083326B05C0; Tue, 15 Dec 2026 16:54:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0375E6B05BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 738B01407A8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:24 +0000 (UTC)
X-FDA: 85547571648.16.592019E
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by imf12.hostedemail.com (Postfix) with ESMTP id B38F140009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:22 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MwXOHTIl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3DbchawgKCGIDMATLACKGOOGLE.COMLINUX-MMKVACK.ORG@flex--dmatlack.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3DbchawgKCGIDMATLACKGOOGLE.COMLINUX-MMKVACK.ORG@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371662;
	b=uK6EOj6J2QNKvYDSU8imOlXYp6VWni2V3TruQhma2+ySuJ07UF0ZamJkI1lXUMLBYbH/A9
	ryfKkHI0yhO4vPTXlTzC5aSdViqKDLBpp1roeOVKNFBBXJw2OEAuvaeSQxt2d2y2lWvf3W
	J0IUVq3bVLfUaQG8jCO+D71HE6ewCtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371662;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
	b=MMdhhIO7ywLxtHz3+eWbDzet0tXM5T7q8JxXhHOxJNeOMh5tHsBNFhrUcsPulAdwsxW7gI
	x4IHbD2DEGhkV17htgom+J3o6yZJtLp0jcWKhjy0Y1GCLy0UkI9fGK0NVsZC1i8fRamdPL
	RsK1a0wa4fwYoKQsKrDqMirDZ5tCViw=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MwXOHTIl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3DbchawgKCGIDMATLACKGOOGLE.COMLINUX-MMKVACK.ORG@flex--dmatlack.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3DbchawgKCGIDMATLACKGOOGLE.COMLINUX-MMKVACK.ORG@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfa6a0734so732775eaf.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371662; x=1797976462; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=MwXOHTIlo9IYHXJTI33CcMwqDz+IwGXxmCYuHeUMmTTCk9cJaGM2wtxNuKsOI5Kw9v
         yiZPHvKCyDBPoc7uqGwMLAiO1cDKJTVuLqFNEPqXnjHaGtcqPrYeIBIPNtNYzImczI70
         XSc+Z+LnPddxV1nOOUFzgdSmTGh12ZcY51Z/jvOE6UwiGuXnx1+vvlX48W70WFE84BwN
         ELHRipXLNCZSP59wG3pzL3IUIsuTdYdwS3NIk+AE43Fwl56UaX4//UEVXK01isdjSEHH
         s6cp2BhCd8ZJ+dDQcaHp4jR3G5pgpPczG9r4DiyVlbELKWi/Yek3Di+CtLjhTldXp4T4
         rp5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371662; x=1797976462;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jHm5yScMt8qnlQ1N7dF9R1exHYDbO3WeX5sEEgjs62o=;
        b=US+c2zRJSIGvZtPjj8zbRomGtg4VB//wiXvbsrcoJqgOjhVNdlleSzxIgqN7rhl/kC
         MtXrYx27wbuvtMt+JSR6ohsu7VSgu+t1iXOcmvjO59x44kXzSMkFXZP5uFFOIc5lK+vL
         c52fLq3obE4YaKnNHvol+97DG18Vz/kN8GnoAiy5psI80pOwJniMlfhpMGYpGSrW36b7
         6oyAUooEvJELz4h/gSg9/np87wovGZUs3c6Ef32v3wxLf3RAafKc7EHqIZHkAuDyKRns
         h1xk2puMQ9TIlPrtOCstcL0QPcO2D4UZWUNa1C/lFcUMN/xYV+NHnW1vmMVqRUBAjlsR
         fgiA==
X-Forwarded-Encrypted: i=1; AL+hErE/Ps8G1SOZN9i+I3xWSa6lQI1y5J0S1dVDvyQDvkHLIsQ4q+HX7P7c3vKaRdnJ9eiOLELIUNGDBg==@kvack.org
X-Gm-Message-State: AB4q+uHYGSNpu7fVmgd34wlp7DZZpz6ii+0srYZA8kpdPlIjhVpAna8x
	fMpp1HAo3MpSX1U0vkFKRHmx8Osu5RVShLtdt8lAcnGWrWpNlEKo/o29bNlwkceZdDx3znT/zQX
	ZAToOsSjqDmxBkQ==
X-Received: from iow1.prod.google.com ([2002:a05:6602:6881:b0:9c4:b80b:7605])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-71f6797d23amr398001eaf.36.1797371661710;
 Tue, 15 Dec 2026 13:54:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:57 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-12-dmatlack@google.com>
Subject: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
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
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3daku6hkorgqtjsghyn1i8eqcwgmroeg
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B38F140009
X-HE-Tag: 1797371662-126518
X-HE-Meta: U2FsdGVkX18C2kQnkfTHL4lpPhngNgoXGiy0pr0SVIGIjcdo+8hEQVm24hweg0t4MX6Qk0/Yupn9GpEQNd4M5KP/SoMI/2Zu+cRs6l3OdSv96BI4Q3RUPA3JkvrX+yfXgypNkxElDbqrwtv0WqQ9i808KS2fnyzDCoODXVHQH58NyEC9f2glnKk9iSvvci6ijR4EBgmANMoPlwSyCNGSsCEfRxrSdDYkv3jXCpx45KuAdHStXn14NetDnrVjcKbpCccL0KQaQxdiod7ywncnAQizzWgV5FdJX39ngraFWVupbSsziDvZR0Wy/VD7r66o03aV7Om0eARK2XYN0EvV9IUMgOhinSS/rq79JEx0NqrqQp3Celo8plpOqS8mIzBCwzP0PDoOinpJEMifYd2sT+c0P9k2EuL/zix9B4mQUpS1f5AMamwvaIQJCJRW4TqAc+FQRcWfr7kByt61MnUIhtlJstwUNZZX4Uz49tWXF8IQDPcf7GQr5Hcy8Ilf87sSCIbpfdVmcH3feuZyXMOlTsCxxqHUMvSLKBxCLecmDV8JbgarGErxyatOrf37HQ8f5A75PwoqFQrVzast7ldKUXwotLRfoDOASn8RyyGqxt8MgkxvITllI+NOebF+EeyeR4k9OXVrsdPEVRb8NbFb9BKmyfVffqPLj+NfMv7kKqYaoYbQEz5v4l7rnnTrdjlNQdgR3UsTElJxkhvGpcFWXiFZbWgWtIObIxLKCm/6XkaaU3L+mB0m+xglwvzYW83+YhxcW9NaOfYCvAo/weWbBVz1GZi1UMDtgiop3hqQsJyJq3PMSEuG/UU9yjHCe+Ri8+p2nNkSmkKaigNX8IJy6+ub3qibag5+38bIE6DFAnRSeYS9P/Qo6MoJ/5+fxY/AkbFo4aNl6qxGMiS426zV5tJS/NjbRlJkisOsUrekzgOuL4biCnC39RyfWMugBpM4Olv576Ml2UuoPUHoVMJ
 115z74ht
 Lg6jh5tb5tOlGC3yamyS/6ZSMYn1T9DAH/HkPZuOLbDUMvwQ6+ok+zPwN7T4oPDlLUmF1psFCtEuVYYUfliAnDACBkmIGbZGP/tVq7HpDvyf3D1mNGc/x1IqEeAij68TY9Tf0xgn4avQHmuCfZGlzgy2nP12anleqnyy5Kq/GAQHctZaeynJZifr1gEj/MLDT9vD/n3O7MGn7swqNQhDI5e8P9H5yGC7gBESXDPl8scTCyWAPSL6o+OdDs0NdmJve00wdk6OnO6xpsdsopxRLxpd+yCXO0aM7iBSZSUQJnjSinEkrRGB2jSFSsjN1yGS7NznHN4nx59ZlUhH/4pEKWZyE55Ys52Igeg4hp1gzlsJhjhujeeGLwnj2AMGGtOKcgPdFd52UO80t9WRVvAFD2NGt1XAT7h2iO9vDczm3F4q2Daci29LvswyAVcZR+G4uhwYclAUJzZuIXY281yrbog5W4SOc4owQWtk7wj5UfzeCsKy7iLYTWpf/UgAEFN4RPaEUgBVYzfIzF4itOhf5ORRQ/o+BGadge+xACDWKEjRq00BPMUJgVExwx2k99mp2j0Vw9k7xSVqTOdaSmHdMIkXDuz9pAUTxC/XWydGvnLY06eC3EwEYVeOPMy6wUReRfjPW99u8H1GwzunBOLRCe20/QL7zJKdrZ2YrZK79/MH7cK/f5vJJndUYYWid/kiN3C2ftq5lOmF4/4AxxmOxx1SU1/cZT0ykE+SoLx8IHXXnw7jNdOaTQxIsaem4CyYwwNZzaa1k1xDE2tL6YdOosl0GZKvWc2WAujEZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the AER mask, severity, capability and root command
registers through the per-device saved config store instead of a private
pci_cap_saved_state buffer.

Describe the registers in aer_saved_regs[] and drive the reservation, save,
and restore loops from it. Previously the three had to be kept in the same
order by hand, and pci_aer_init() encoded the register count as a bare 4 or
5.

Reserve the registers in pci_reserve_aer_state(), called from
pci_aer_init(). pci_aer_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/aer.c | 71 +++++++++++++++++++++---------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 8708ca3257bb..3d088a3ca215 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -352,54 +352,62 @@ int pci_aer_clear_status(struct pci_dev *dev)
 	return pci_aer_raw_clear_status(dev);
 }
 
+/*
+ * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * only implemented by Root Ports and Root Complex Event Collectors (PCIe
+ * r6.0, sec 7.8.4.9) and so must come last.
+ */
+static const u16 aer_saved_regs[] = {
+	PCI_ERR_UNCOR_MASK,
+	PCI_ERR_UNCOR_SEVER,
+	PCI_ERR_COR_MASK,
+	PCI_ERR_CAP,
+	PCI_ERR_ROOT_COMMAND,
+};
+
+static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
+{
+	if (pcie_cap_has_rtctl(dev))
+		return ARRAY_SIZE(aer_saved_regs);
+
+	return ARRAY_SIZE(aer_saved_regs) - 1;
+}
+
 void pci_save_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_COR_MASK, cap++);
-	pci_read_config_dword(dev, aer + PCI_ERR_CAP, cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_read_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, cap++);
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
 }
 
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
+	unsigned int i;
 
 	if (!aer)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
-	if (!save_state)
-		return;
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_restore_dword(dev, aer + aer_saved_regs[i]);
+}
 
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_UNCOR_SEVER, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_COR_MASK, *cap++);
-	pci_write_config_dword(dev, aer + PCI_ERR_CAP, *cap++);
-	if (pcie_cap_has_rtctl(dev))
-		pci_write_config_dword(dev, aer + PCI_ERR_ROOT_COMMAND, *cap++);
+static void pci_reserve_aer_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	for (i = 0; i < aer_nr_saved_regs(dev); i++)
+		pci_saved_config_reserve(dev, dev->aer_cap + aer_saved_regs[i],
+					 sizeof(u32));
 }
 
 void pci_aer_init(struct pci_dev *dev)
 {
-	int n;
-
 	dev->aer_cap = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ERR);
 	if (!dev->aer_cap)
 		return;
@@ -415,14 +423,7 @@ void pci_aer_init(struct pci_dev *dev)
 	ratelimit_state_init(&dev->aer_info->nonfatal_ratelimit,
 			     DEFAULT_RATELIMIT_INTERVAL, DEFAULT_RATELIMIT_BURST);
 
-	/*
-	 * We save/restore PCI_ERR_UNCOR_MASK, PCI_ERR_UNCOR_SEVER,
-	 * PCI_ERR_COR_MASK, and PCI_ERR_CAP.  Root and Root Complex Event
-	 * Collectors also implement PCI_ERR_ROOT_COMMAND (PCIe r6.0, sec
-	 * 7.8.4.9).
-	 */
-	n = pcie_cap_has_rtctl(dev) ? 5 : 4;
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_ERR, sizeof(u32) * n);
+	pci_reserve_aer_state(dev);
 
 	/*
 	 * Advisory Non-Fatal Errors are masked by default (PCIe r7.0, sec
-- 
2.98.0.rc1.299.g237ac43ce3-goog


