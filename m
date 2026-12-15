Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C2C6606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o+CcWMxq
Received: by kanga.kvack.org (Postfix)
	id 5E2686B05C5; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 565856B05C7; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 454386B05C8; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CDD676B05C5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 44CE7A07C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:32 +0000 (UTC)
X-FDA: 85547571984.26.C8E2C54
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7A08E1A0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:30 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o+CcWMxq;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3FbchawgKCGoLUIbTIKSOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--dmatlack.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3FbchawgKCGoLUIbTIKSOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371670;
	b=cs6aBeYkB5K2l7kbi2nm85SGu2HzZJ7+4MT6CRHVewt7rdGR3vQCWK8e3gVDvasHB9afG1
	Ydl2k316JnY1z1tsUOeCIRVi32xQYNPAueQDd5LptM8R/r0m88ZcTD1TcTLPrFbXHsr0Gf
	pR/AfhveK10W7nmU7m/XLuzObMwo3ac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
	b=w4OcciFs2JNp5PJIg7uUmM7f4GOXV4Esj9/Up66AR4rqdHWATpnhSiAUvhh2zEOhfMa9Az
	SM/Re7rRd2L/jMZalDEyTBPOzobIJomWjv0q9RUVkzEPLQJrd47GEOUmG/JYSgjLS3tUzp
	Bd0ht15CzwfqEMYxFf6V/2M5xPaYQgo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=o+CcWMxq;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3FbchawgKCGoLUIbTIKSOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--dmatlack.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3FbchawgKCGoLUIbTIKSOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--dmatlack.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8255327a28fso1240676a34.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371669; x=1797976469; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
        b=o+CcWMxq6/kufkC3qAYL6/4eXaicZOA6FT8BZguuR+h+RtFf5tqoFB708qax+IMOUh
         99GPai4DJ7AUn01tDjscclp578Wl2f+VuSWws5uK9SrWaEcZc1OztuwmPtS//jjYdznh
         Mr+9rar3LI8PmDGIYHqDxqChip12vhGg2XGJ2BGXp+vFYGEcF+OfzUf0z2/FItQq0HKM
         ptvRe9gqCKdXEShvuAkKMnu37TTrk4FyPlVEcjYOJtM+b1TmZg+Ixs7Juz+RJEhOHr8o
         REeMfED1vm7IyweNUFwBUWRZUKxFXwAXKLyeiv2HTTPmefSmhJbp2J4KKDkFl0K0FQwb
         MRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371669; x=1797976469;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JjtSPj9GytOI1UUQAlMaYxpB7BZbKef0+7vHC1+eml8=;
        b=2PHYk9Vy7mKSN5kRj3QJKYcrpSfELvqUvQEIiO04JsFiBO0ekIMabxOn+pebDodbnm
         6roz02ItWixzIIlgCNUh8cB3VXT+B3bG6SReDlIsido1CzGTwoRSSxJQsb3UZ6BJ7Ref
         Chx+QefVo1wsXqBf9gC8jEK9/lYv/Iyy5sKz1jmFgRgWtKxjzoLz+9mhXaykwAHWTgXz
         xYXc4H+gzbTp1lyXnodeiydh5hmgBQutzWp/HtJoXnDtQXb1woZbgvdxIrzworXDRtA/
         oiWfnErTePSBZDgNoEOpyiGl3hxE7b0ykq1sKo3UA4XvpRbDd5ZAbMOoLsrfVDj53ttQ
         2wcA==
X-Forwarded-Encrypted: i=1; AL+hErFirQikT64OKy4FZS5icqe/4j412sppxOUBe4rLu2FXe/IjgykJroWtgmTYKTVpv9kdkuIcO4GiMg==@kvack.org
X-Gm-Message-State: AB4q+uFAmZyXhNsbRcP1E9avFesdJQFlXZXx4uEnvqOg2CBGBq4jkksO
	VeDhAx/G/WSVl1PlNGumvG55V+MKkWWhIujTO1M0r/3x8fPgKkGD+AKLJDXj/CJVLHrRtB8WhxW
	lYWNr1NOm+R9wUA==
X-Received: from iobz27.prod.google.com ([2002:a05:6602:a7db:b0:9c4:c2b7:385f])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1795:b0:71a:f754:a235 with SMTP id 006d021491bc7-71f6ebbef14mr410930eaf.73.1797371669328;
 Tue, 15 Dec 2026 13:54:29 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:04 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-19-dmatlack@google.com>
Subject: [PATCH v3 18/20] PCI: Save reserved capability registers in a single pass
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
X-Stat-Signature: geeohkozhiahu33nbp7aiwpnjzeowxkc
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7A08E1A0014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797371670-92958
X-HE-Meta: U2FsdGVkX18dNFw6ajxFoQq6K22OHMXuS6ZH3LWscveRccU4t9u/EYPW9nnP2vOyYJ1NzyqxWytUvq6VvSnBl+TTUBtJ+GhmuDzOSlE6IgqflE0V+orOOHQ14NYelayvb8y6opiH8IAEp+XpuMGQeJ2trx72Jv9yF57gGFqfDxDDH9WmU6Pk3iCXgHeQSHgNgsziFLNai/c8hn1d6o7bzFRsD/plIXzc3jvSWfgvxEqT2aMT4kBTYyV3zXxStQuiMcfUjp8gEW8H686jCAobenR0gkKuNnamCeDYPeeBx8BKFpLdDtw/Rm0pX+WhkvmCg12HJM4YUzhfN/cmqnJHZcDi0HmEq0mzL9f76EtX6TQOdQeXTUGMUWuYL9SA9H+Omjgttw+EceDb8mJlmuCqoeiJqghP7Kvz9Z3k1sSe5BhyxY6j3EuUL9Hscceo61Lm96qShf4RSOGLjHBM+C71RoOnAQ2EEmtRboRBSpzKHZ6eCoSS99S69gH9RqRIjDdy3sXjpTZiUZZ29M9bZvYwi5wJs5pCJdOxgL8m6eFsd3x1hwJJGBppzrUu61fMobX320zXR4vZzluoQIb7fpLXHHAwkEZS4IGH10vHaiR9ZaX1xN4u6sg62qOUEj5HzmM4WgH7nfpbdIHYRgL20WbzdYR2S1bksEUBsimVEcwEspR5BAor3N1RUbsV0Tmu6L/pnQ3wYQS2mDYQpLdUkLApBZjibjKlkIedDe6CyBJxHG3CDCgNRsjWDi4MgpJcB03oDVhOyEGSMwqK9gsW+7gYzSEKPeE+8GLy/Vwv8OUJSay4Doi6jzUsVIta9wOUQycgqQn2TY5COeXKWtfbfXUKq4wp29b62VIzBFl7edHUm5fXuM87eiWwVSPYiWlCBuE/znrNeC7lQVNSL5K1aavTeQUPK4BQeSt48uL8he8V/r2QgieS9cezmhiyKMM2bLyeVJsxceeH7PMoVURwITO
 O3E9xcIF
 Gj82IWYg3UkURS9ZzAXtodWdnbWTVfZPZrsYT72RfS1wap7KltCEsr6eYFUoc62Aev7lGaqcbn49LCeyydV8zILQfEmJnTziECHNbmahBM56YSqDtvsJ49T7AWlkictFCeh4y7wQKc+c6onN2obEKzLd/VhP8qzqD3lIAaSsb9tIEc1TpLsHkrn3mZE7611OrbFHGJwkJa897Wp9QQkcn8m5nnK5RvIHyBZ7EiONJk5N5wH/3ffgHhvCw6rb5eyMithxNtimXLx1kEewmIzRB9X/J0+tfpihVrgAqXLLiuzsplf2ksaTvLQrFU9GJILYV4ayY2KJDYNzdrka4Rn0TVN+xU/5u5xPNZfGqiP+l6Qbw42eTDcg2SQb86rSgSs0FN4Y4WTjSmCkON26um1sPuycL+ZsXUWPB74/K49B2/h9WSkuGyZ9ul/ItL5l8LEDiP6kdDXdHj0dx7XfpldpW4KsAIYVjt1luusowKGhLIyb83XQzVZSRG6arPPQfrwhHNweHAhkrrH91RjdvSJaC5v6wvBrUnmxh/CGgyg/er0cmzLNt8NbZvacmZQyi0QLrK5DppqGA07B3kxPxiNS3K/JzzgZULNVdP0wTtf+cNa1w4NQZYXvkNVz9vouCdoUp56W1Le7znsJ9OeFr8EHQEs0/Nl6mLMUFaMh1/Qq7A6O7acnbRrsVxvgALBWQGyz2YRBEzRncAG+gsYo+jQPvZ9WF3yPwms/DFN+RJpz/kAlKdfDMZQZ6ndyWGLd86lhoUAlzEX57w+5JHfBWtI3/eQqv4nRKe3S4v2huDXIR0AZzzmn1JMGk0R1Hu3jJesmUaj5qfSv34baUDtL/ZBBarILeeg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save every reserved capability register in pci_save_state() with one
walk of the reservation bitmap instead of a save function per
capability. Every capability now reserves its registers during device
setup, so the bitmap already records exactly which configuration space
DWORDs need to be read.

Delete pci_save_pcie_state(), pci_save_pcix_state(), pci_save_ltr_state(),
pci_save_aer_state(), pci_save_ptm_state(), pci_save_tph_state(),
pci_save_dpc_state() and pci_save_vc_state(), along with the PCI_VC_SAVE
arm of the Virtual Channel walker.

Keep pci_save_aspm_l1ss_state(), which also saves the parent's L1SS
registers into the parent's store, and call it from pci_save_state()
instead of the deleted pci_save_pcie_state(). Keep pci_save_acs_state()
too, but only for pci_enable_acs(), which refreshes the saved ACS
registers after a driver binds.

The walk reads raw DWORDs, where pci_save_pcie_state() used
pcie_capability_read_word(). Only the PCIe capability registers the
device implements are reserved, and the accessor reads those raw too, so
their saved values are unchanged.

Skip a Downstream Port's L1SS Control registers in the walk. The device
below the port saves them, through pci_save_aspm_l1ss_state(), and
pcie_config_aspm_link() saves them again through that device when it
changes them. The port's own pci_save_state() never saved them, and
doing so would race with those updates. Record that a port's L1SS
registers are saved this way in a new l1ss_saved_by_child flag in struct
pci_saved_config, which fits in existing padding.

Every other capability was already saved a DWORD at a time by
pci_saved_config_save_word() and pci_saved_config_save_dword(), so its
saved values are unchanged. Capabilities whose save function had a
runtime guard, e.g. TPH only saved its registers while TPH was enabled,
now get a few extra configuration space reads; restore keeps those
guards.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 55 ++++++++----------------------------
 drivers/pci/pci.h          | 11 +-------
 drivers/pci/pcie/aer.c     | 14 +--------
 drivers/pci/pcie/aspm.c    | 26 ++++++-----------
 drivers/pci/pcie/dpc.c     |  9 ------
 drivers/pci/pcie/ptm.c     |  8 ------
 drivers/pci/saved-config.c | 58 +++++++++++++++++++++++++++++++++++---
 drivers/pci/tph.c          | 22 ---------------
 drivers/pci/vc.c           | 45 ++++++-----------------------
 include/linux/pci.h        |  4 +++
 10 files changed, 88 insertions(+), 164 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 8ab5acf4f3ea..5569aec9bd32 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1132,7 +1132,9 @@ static void pci_reserve_acs_state(struct pci_dev *dev)
  * @dev: the PCI device
  *
  * Record the ACS configuration currently programmed in hardware so that
- * pci_restore_acs_state() can reapply it after a reset.
+ * pci_restore_acs_state() can reapply it after a reset. pci_save_state()
+ * saves these registers along with every other reserved register, so this is
+ * only needed to refresh them outside of pci_save_state().
  */
 static void pci_save_acs_state(struct pci_dev *dev)
 {
@@ -1868,29 +1870,6 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
 	return _pci_find_saved_cap(dev, cap, true);
 }
 
-static void pci_save_pcie_state(struct pci_dev *dev)
-{
-	unsigned int i;
-	u16 val;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
-		u16 reg = pcie_saved_regs[i];
-		int pos = dev->pcie_cap + reg;
-
-		if (!pci_saved_config_reserved(dev, pos))
-			continue;
-
-		pcie_capability_read_word(dev, reg, &val);
-		pci_saved_config_set_word(dev, pos, val);
-	}
-
-	pci_save_aspm_l1ss_state(dev);
-	pci_save_ltr_state(dev);
-}
-
 static void pci_reserve_pcie_state(struct pci_dev *dev)
 {
 	unsigned int i;
@@ -1958,17 +1937,6 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static void pci_save_pcix_state(struct pci_dev *dev)
-{
-	int pos;
-
-	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!pos)
-		return;
-
-	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
-}
-
 static void pci_reserve_pcix_state(struct pci_dev *dev)
 {
 	int pos;
@@ -2007,14 +1975,15 @@ int pci_save_state(struct pci_dev *dev)
 	}
 	dev->state_saved = true;
 
-	pci_save_pcie_state(dev);
-	pci_save_pcix_state(dev);
-	pci_save_dpc_state(dev);
-	pci_save_aer_state(dev);
-	pci_save_ptm_state(dev);
-	pci_save_tph_state(dev);
-	pci_save_acs_state(dev);
-	pci_save_vc_state(dev);
+	pci_saved_config_save_all(dev);
+
+	/*
+	 * L1SS is the one capability whose state is not saved entirely in
+	 * this device's store: a device's L1 substates only take effect if
+	 * its upstream port is programmed to match, so the two are saved and
+	 * restored together.
+	 */
+	pci_save_aspm_l1ss_state(dev);
 
 	return 0;
 }
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index f41812d1bd48..3f60f00b538d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -281,6 +281,7 @@ bool pci_saved_config_available(struct pci_dev *dev);
 int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
 			     unsigned int len);
 bool pci_saved_config_reserved(struct pci_dev *dev, unsigned int off);
+void pci_saved_config_save_all(struct pci_dev *dev);
 void pci_saved_config_save_word(struct pci_dev *dev, unsigned int off);
 void pci_saved_config_save_dword(struct pci_dev *dev, unsigned int off);
 void pci_saved_config_restore_word(struct pci_dev *dev, unsigned int off);
@@ -374,7 +375,6 @@ void pci_vpd_init(struct pci_dev *dev);
 extern const struct attribute_group pci_dev_vpd_attr_group;
 
 /* PCI Virtual Channel */
-void pci_save_vc_state(struct pci_dev *dev);
 void pci_restore_vc_state(struct pci_dev *dev);
 void pci_reserve_vc_state(struct pci_dev *dev);
 
@@ -956,7 +956,6 @@ struct rcec_ea {
 #endif
 
 #ifdef CONFIG_PCIE_DPC
-void pci_save_dpc_state(struct pci_dev *dev);
 void pci_restore_dpc_state(struct pci_dev *dev);
 void pci_dpc_init(struct pci_dev *pdev);
 void dpc_process_error(struct pci_dev *pdev);
@@ -964,7 +963,6 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev);
 bool pci_dpc_recovered(struct pci_dev *pdev);
 unsigned int dpc_tlp_log_len(struct pci_dev *dev);
 #else
-static inline void pci_save_dpc_state(struct pci_dev *dev) { }
 static inline void pci_restore_dpc_state(struct pci_dev *dev) { }
 static inline void pci_dpc_init(struct pci_dev *pdev) { }
 static inline bool pci_dpc_recovered(struct pci_dev *pdev) { return false; }
@@ -1089,25 +1087,21 @@ static inline int pci_resource_num_to_vf_bar(int resno)
 
 #ifdef CONFIG_PCIE_TPH
 void pci_restore_tph_state(struct pci_dev *dev);
-void pci_save_tph_state(struct pci_dev *dev);
 void pci_no_tph(void);
 void pci_tph_init(struct pci_dev *dev);
 #else
 static inline void pci_restore_tph_state(struct pci_dev *dev) { }
-static inline void pci_save_tph_state(struct pci_dev *dev) { }
 static inline void pci_no_tph(void) { }
 static inline void pci_tph_init(struct pci_dev *dev) { }
 #endif
 
 #ifdef CONFIG_PCIE_PTM
 void pci_ptm_init(struct pci_dev *dev);
-void pci_save_ptm_state(struct pci_dev *dev);
 void pci_restore_ptm_state(struct pci_dev *dev);
 void pci_suspend_ptm(struct pci_dev *dev);
 void pci_resume_ptm(struct pci_dev *dev);
 #else
 static inline void pci_ptm_init(struct pci_dev *dev) { }
-static inline void pci_save_ptm_state(struct pci_dev *dev) { }
 static inline void pci_restore_ptm_state(struct pci_dev *dev) { }
 static inline void pci_suspend_ptm(struct pci_dev *dev) { }
 static inline void pci_resume_ptm(struct pci_dev *dev) { }
@@ -1162,7 +1156,6 @@ bool pcie_wait_for_link(struct pci_dev *pdev, bool active);
 int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
-void pci_save_ltr_state(struct pci_dev *dev);
 void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
@@ -1373,7 +1366,6 @@ extern const struct attribute_group aer_attr_group;
 void pci_aer_clear_fatal_status(struct pci_dev *dev);
 int pci_aer_clear_status(struct pci_dev *dev);
 int pci_aer_raw_clear_status(struct pci_dev *dev);
-void pci_save_aer_state(struct pci_dev *dev);
 void pci_restore_aer_state(struct pci_dev *dev);
 #else
 static inline void pci_no_aer(void) { }
@@ -1382,7 +1374,6 @@ static inline void pci_aer_exit(struct pci_dev *d) { }
 static inline void pci_aer_clear_fatal_status(struct pci_dev *dev) { }
 static inline int pci_aer_clear_status(struct pci_dev *dev) { return -EINVAL; }
 static inline int pci_aer_raw_clear_status(struct pci_dev *dev) { return -EINVAL; }
-static inline void pci_save_aer_state(struct pci_dev *dev) { }
 static inline void pci_restore_aer_state(struct pci_dev *dev) { }
 #endif
 
diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 3d088a3ca215..896a714338c5 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -353,7 +353,7 @@ int pci_aer_clear_status(struct pci_dev *dev)
 }
 
 /*
- * AER registers saved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
+ * AER registers reserved and restored by the PCI core. PCI_ERR_ROOT_COMMAND is
  * only implemented by Root Ports and Root Complex Event Collectors (PCIe
  * r6.0, sec 7.8.4.9) and so must come last.
  */
@@ -373,18 +373,6 @@ static unsigned int aer_nr_saved_regs(struct pci_dev *dev)
 	return ARRAY_SIZE(aer_saved_regs) - 1;
 }
 
-void pci_save_aer_state(struct pci_dev *dev)
-{
-	int aer = dev->aer_cap;
-	unsigned int i;
-
-	if (!aer)
-		return;
-
-	for (i = 0; i < aer_nr_saved_regs(dev); i++)
-		pci_saved_config_save_dword(dev, aer + aer_saved_regs[i]);
-}
-
 void pci_restore_aer_state(struct pci_dev *dev)
 {
 	int aer = dev->aer_cap;
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index db59a537eb8b..9a203f710a76 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -27,21 +27,6 @@
 
 #include "../pci.h"
 
-void pci_save_ltr_state(struct pci_dev *dev)
-{
-	int ltr;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!ltr)
-		return;
-
-	/* Some broken devices only support dword access to LTR */
-	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
-}
-
 void pci_reserve_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
@@ -80,8 +65,13 @@ void pci_reserve_aspm_l1ss_state(struct pci_dev *pdev)
 		return;
 
 	/* PCI_L1SS_CTL1 and PCI_L1SS_CTL2 are adjacent DWORDs */
-	pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
-				 2 * sizeof(u32));
+	if (pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
+				     2 * sizeof(u32)))
+		return;
+
+	/* See pci_saved_config_l1ss_saved_by_child() */
+	if (pcie_downstream_port(pdev))
+		pdev->saved_config.l1ss_saved_by_child = true;
 }
 
 void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
@@ -101,7 +91,7 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 
 	/*
 	 * Save L1 substate configuration. The ASPM L0s/L1 configuration
-	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_save_pcie_state().
+	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_saved_config_save_all().
 	 */
 	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
 	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 1cf683ef813d..a81d0a1951e8 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -43,15 +43,6 @@ static const char * const rp_pio_error_string[] = {
 	"Memory Request Completion Timeout",		 /* Bit Position 18 */
 };
 
-void pci_save_dpc_state(struct pci_dev *dev)
-{
-	if (!dev->dpc_cap ||
-	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
-		return;
-
-	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
-}
-
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
 	if (!dev->dpc_cap ||
diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index b932d0b40b04..be21d9bdb978 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -93,14 +93,6 @@ void pci_ptm_init(struct pci_dev *dev)
 		dev->ptm_requester = 1;
 }
 
-void pci_save_ptm_state(struct pci_dev *dev)
-{
-	if (!dev->ptm_cap)
-		return;
-
-	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
-}
-
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
 	if (!dev->ptm_cap)
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 0ee6f22f3d00..7071c3b86081 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -147,10 +147,11 @@ static u32 *pci_saved_config_lookup(struct pci_dev *dev, unsigned int off,
  * @off: offset of the register in configuration space
  * @len: size of the register in bytes
  *
- * Reserve room to save the register at @off, which may then be saved with
- * pci_saved_config_save_word() and friends. Must be called during device
- * setup, after pci_saved_config_init() and before the store is finalized.
- * The configuration space header is always saved, and cannot be reserved.
+ * Reserve room to save the register at @off, so that
+ * pci_saved_config_save_all() saves it in pci_save_state(). Must be called
+ * during device setup, after pci_saved_config_init() and before the store
+ * is finalized. The configuration space header is always saved, and cannot
+ * be reserved.
  *
  * Return: 0 on success, -ENOMEM if the store could not be allocated, or
  * another negative errno if the register cannot be saved.
@@ -196,6 +197,55 @@ int pci_saved_config_reserve(struct pci_dev *dev, unsigned int off,
 	return 0;
 }
 
+/*
+ * A Downstream Port's L1SS Control registers are saved by the device below the
+ * port, along with its own, and pcie_config_aspm_link() saves them again
+ * through that device when it changes them. The port's own pci_save_state()
+ * must skip them to avoid racing with those updates.
+ */
+static bool pci_saved_config_l1ss_saved_by_child(struct pci_dev *dev,
+						 unsigned int dword)
+{
+	unsigned int off = dword * sizeof(u32);
+
+	if (!dev->saved_config.l1ss_saved_by_child)
+		return false;
+
+	return off == dev->l1ss + PCI_L1SS_CTL1 ||
+	       off == dev->l1ss + PCI_L1SS_CTL2;
+}
+
+/**
+ * pci_saved_config_save_all - save every reserved register
+ * @dev: the PCI device
+ *
+ * Read all of the configuration space DWORDs beyond the header that were
+ * reserved during device setup into the store. pci_save_state() saves the
+ * header itself. Values are stored in ascending offset order, matching the
+ * bitmap walk. A Downstream Port's L1SS Control registers are skipped.
+ */
+void pci_saved_config_save_all(struct pci_dev *dev)
+{
+	unsigned int nbits = pci_saved_config_nbits(dev);
+	struct pci_saved_config *cfg = &dev->saved_config;
+	unsigned int dword = PCI_STD_HEADER_DWORDS, i = 0;
+
+	if (!pci_saved_config_available(dev))
+		return;
+
+	for_each_set_bit_from(dword, cfg->dword_map, nbits) {
+		/* Every reserved DWORD has a slot, even if it is skipped */
+		u32 *ptr = &cfg->dword_val[i++];
+		u32 val;
+
+		if (pci_saved_config_l1ss_saved_by_child(dev, dword))
+			continue;
+
+		pci_read_config_dword(dev, dword * sizeof(u32), &val);
+		WRITE_ONCE(*ptr, val);
+	}
+}
+
 /**
  * pci_saved_config_save_dword - save a 32-bit register
  * @dev: the PCI device
diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 12b513b3a353..a4384ba3eeaf 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -459,28 +459,6 @@ void pci_restore_tph_state(struct pci_dev *pdev)
 	}
 }
 
-void pci_save_tph_state(struct pci_dev *pdev)
-{
-	int num_entries, i, offset;
-
-	if (!pdev->tph_cap)
-		return;
-
-	if (!pdev->tph_enabled)
-		return;
-
-	/* Save control register */
-	pci_saved_config_save_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
-
-	/* Save all ST entries in extended capability structure */
-	offset = PCI_TPH_BASE_SIZEOF;
-	num_entries = pcie_tph_get_st_table_size(pdev);
-	for (i = 0; i < num_entries; i++) {
-		pci_saved_config_save_word(pdev, pdev->tph_cap + offset);
-		offset += sizeof(u16);
-	}
-}
-
 void pci_no_tph(void)
 {
 	pci_tph_disabled = true;
diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index 2f671ac285f9..74e11f1156cd 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -19,12 +19,11 @@
 /* What to do with the registers of a VC capability */
 enum pci_vc_op {
 	PCI_VC_RESERVE,		/* Reserve room to save them */
-	PCI_VC_SAVE,		/* Copy them into the saved config store */
 	PCI_VC_RESTORE,		/* Write the saved values back */
 };
 
 /**
- * pci_vc_do_word - Reserve, save, or restore a word
+ * pci_vc_do_word - Reserve or restore a word
  * @dev: device
  * @pos: config space position
  * @op: what to do with it
@@ -36,9 +35,6 @@ static int pci_vc_do_word(struct pci_dev *dev, int pos, enum pci_vc_op op)
 	switch (op) {
 	case PCI_VC_RESERVE:
 		return pci_saved_config_reserve(dev, pos, sizeof(u16));
-	case PCI_VC_SAVE:
-		pci_saved_config_save_word(dev, pos);
-		break;
 	case PCI_VC_RESTORE:
 		if (!pci_saved_config_reserved(dev, pos))
 			return -ENOENT;
@@ -51,7 +47,7 @@ static int pci_vc_do_word(struct pci_dev *dev, int pos, enum pci_vc_op op)
 }
 
 /**
- * pci_vc_do_dwords - Reserve, save, or restore a series of dwords
+ * pci_vc_do_dwords - Reserve or restore a series of dwords
  * @dev: device
  * @pos: starting config space position
  * @dwords: number of dwords
@@ -70,18 +66,14 @@ static int pci_vc_do_dwords(struct pci_dev *dev, int pos, int dwords,
 	/*
 	 * The device supplies the table offsets and sizes, so what it reports
 	 * now may not match what was reserved during setup, e.g. if it is no
-	 * longer responding. Save or restore all of the table, or none of it.
+	 * longer responding. Restore all of the table or none of it.
 	 */
 	for (i = 0; i < dwords; i++)
 		if (!pci_saved_config_reserved(dev, pos + i * sizeof(u32)))
 			return -ENOENT;
 
-	for (i = 0; i < dwords; i++, pos += sizeof(u32)) {
-		if (op == PCI_VC_SAVE)
-			pci_saved_config_save_dword(dev, pos);
-		else
-			pci_saved_config_restore_dword(dev, pos);
-	}
+	for (i = 0; i < dwords; i++, pos += sizeof(u32))
+		pci_saved_config_restore_dword(dev, pos);
 
 	return 0;
 }
@@ -253,13 +245,13 @@ static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res)
 }
 
 /**
- * pci_vc_do_saved_config - Reserve, save, or restore VC state
+ * pci_vc_do_saved_config - Reserve or restore VC state
  * @dev: device
  * @pos: starting position of VC capability (VC/VC9/MFVC)
  * @op: what to do with the registers found along the way
  *
- * Walking Virtual Channel config space is complicated, so reserving, saving
- * and restoring it are all driven from one function to reduce code and
+ * Walking Virtual Channel config space is complicated, so reserving and
+ * restoring it are both driven from one function to reduce code and
  * guarantee that they agree on which registers are involved.
  *
  * Return: 0 on success, negative errno otherwise.
@@ -390,27 +382,6 @@ static const u16 vc_caps[] = {
 	PCI_EXT_CAP_ID_VC9,
 };
 
-/**
- * pci_save_vc_state - Save VC state to the saved config store
- * @dev: device
- *
- * For each type of VC capability, VC/VC9/MFVC, find the capability and
- * save it to the saved config store.
- */
-void pci_save_vc_state(struct pci_dev *dev)
-{
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vc_caps); i++) {
-		int pos = pci_find_ext_capability(dev, vc_caps[i]);
-
-		if (!pos)
-			continue;
-
-		pci_vc_do_saved_config(dev, pos, PCI_VC_SAVE);
-	}
-}
-
 /**
  * pci_restore_vc_state - Restore VC state from the saved config store
  * @dev: device
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 6140f52f19d9..7981118a6474 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -345,6 +345,9 @@ struct pci_vpd {
  *	       nothing may be reserved
  * @incomplete: set if the device described a register beyond the end of its
  *		configuration space, so a reservation was refused
+ * @l1ss_saved_by_child: set for a Downstream Port whose L1SS Control
+ *			 registers are reserved. The device below the port saves
+ *			 them, so pci_saved_config_save_all() skips them.
  * @dword_map: one bit per DWORD of configuration space, up to
  *	       pci_dev.cfg_size, set if that DWORD is saved. The bits for the
  *	       header are always set.
@@ -361,6 +364,7 @@ struct pci_saved_config {
 	bool		initialized;
 	bool		finalized;
 	bool		incomplete;
+	bool		l1ss_saved_by_child;
 	unsigned long	*dword_map;
 	u32		*dword_val;
 };
-- 
2.98.0.rc1.299.g237ac43ce3-goog


