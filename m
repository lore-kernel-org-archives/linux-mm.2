Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C23C4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pXHTtSzR
Received: by kanga.kvack.org (Postfix)
	id A21766B05BF; Tue, 15 Dec 2026 16:54:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D3286B05C0; Tue, 15 Dec 2026 16:54:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E7E16B05C1; Tue, 15 Dec 2026 16:54:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5632E6B05BF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BB66DA841C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:27 +0000 (UTC)
X-FDA: 85547571774.24.C05F8AF
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf21.hostedemail.com (Postfix) with ESMTP id 092E21C0013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pXHTtSzR;
	spf=pass (imf21.hostedemail.com: domain of 3ELchawgKCGUGPDWODFNJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3ELchawgKCGUGPDWODFNJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371666;
	b=Kupf2imy3yS7qYh38efPs7ZcpWH1HEV5eN4vrwdTFG5dMFbo0zdEM67iFkQgKXsLOQkVX3
	aNWnRwitHPLadkDJ9yS/wiiCC/uEH4W7LM13zU0VvmR8A8M2xg/o5e5yhicwuiK48EEChU
	M9IHSXpBub692a90jJVpAmr1lQOF3vo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
	b=Lb8OhRh2Qrmv9dKKKWakEWr/CwqVGD3I1OFBhOACQmGMWMdM2ig5s8zILvm6VI3plHE4nj
	LYZpXNymKCzGRsWoDsRzJ8b2lmdQEZb+0RDKWqTgMSEliGHElDUXJcZ72xh79Jypyzl1SM
	IbyNMwW7ztHiO783xZPM+XDHBPewtww=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pXHTtSzR;
	spf=pass (imf21.hostedemail.com: domain of 3ELchawgKCGUGPDWODFNJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3ELchawgKCGUGPDWODFNJRRJOH.FRPOLQXa-PPNYDFN.RUJ@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702889d6f22so720238eaf.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371665; x=1797976465; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=pXHTtSzRSqBfu5f4n0KHB/EdEm/NhWngxMHRXOIqwosmB7kpZgm4YOg626TdZbgglF
         271S8Za7YajG+Wm3RWArOnj3NWi9pS7tcAn4cEXwTW5NM2U04JKcTBZI33Ya9QlgQdyG
         eY0hArpl+6wCGPsxd3BvAYpy/fvS2rCiVo50VL3tD6xs97DRwoSdHT1tmmk+2omYoyFG
         5qs2vK9+zp1tuqr/iUIQuFiycxNl/N7a3Q4WKJb1Diulsm7nTLc6Lxz+y3Hw1fH3RuP0
         Lg7vL/6+1bEZUW8fcinqx2PpsbKSw0HzBJum77RhbZJAoG/46s5y0xHQNYz+nqj55w0U
         IF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371665; x=1797976465;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xfDZ0ScuUyJIciljXxFtcG3cywliyGc/U7Q9nFXeUEw=;
        b=YYxwaUd1Hl7HJ0KsnmrPw+VD9ULaBn4CzRqFPdwnTy7Ll+0Sabv/VMCbTs6O3yG2yZ
         AZXBf2AabmNdxoJ9e749yQJYVxmiiLB7xA+m/72kqfsz0qitZY5dpXgAYRCon71TcjqV
         bYYP+IubD7Bq1OzPupeEJHGARSW0TgsvcESmPrMl2gcFgqC1uPy8fpFfRarWcf8J0dqM
         NH/i2MFpeGtg7qENHm7QNcMl3KSvuIe5kJ8yvUaFk97M2qyy8WrDulJUC9tp9dLWczF/
         ++BC3+Tva/Sa87wB/lXOjt4CahDVld3iTeP8KbdpMywaC7Fy/IUn2NwdN/NoQu+qoESZ
         EHyA==
X-Forwarded-Encrypted: i=1; AL+hErHc+cbUXKY4Cm7RI8IIZqqJd0mvVr3z/ExAEvCIPzSnIX/8yCMF8VJQadyP8QSWrdiKY0fOIAUvVg==@kvack.org
X-Gm-Message-State: AB4q+uEC1cmttCSS+J+LC9MwT71EY9HzIB0x8Rn1ixOW/6BIhrC6fA8R
	2gYOqT7ypV8TgkU/7NglOmX4Tc0M4ihaei+A7y/VT9syYrrovUyqhblr0Ybeex7oEABItKN6MHo
	L+ueojSXcXJviEw==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:87ac:6eda with SMTP id 006d021491bc7-71ff7513317mr62196eaf.73.1797371664861;
 Tue, 15 Dec 2026 13:54:24 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:00 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-15-dmatlack@google.com>
Subject: [PATCH v3 14/20] PCI/DPC: Save DPC state in the saved config store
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
X-Stat-Signature: 9knnrne7xtkjfsx5ww1z8uqnfzgbsfcx
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 092E21C0013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797371665-797999
X-HE-Meta: U2FsdGVkX1+Rssu0dGXJnzF8m5RMv3a93+3egdM+3gcVGS+l0lQq0JJVyCSiqwEkHBUAj2p5JWhjVbL4HBt0BTgNpoEJIWbZlcRUURlwDYx06/+5Weh/BVXy8PCKMGUYBAnZ86enlcxh2qr01mONjEgazhyko2qR35RdwxXFgDOP+eQjg4U8hcdG0olDg78CbU/iDRfLX3KClj7Jezg2T7yU19L4oAD4i0ERc5MkDKUn5IxoQfv5fH6qqBgeCJ+5IwREMa1C80ZrvAEpBnMZH/YBeJFYo0Ce0e5U1KWAsnukTk8Uw1lyzV9qSPG2y+VvkQBPZM3m46zarb1ToEdeamYJyTM2dGlFz628LdwkTuT9ATa9kwRHTtLdwTMQCOxviW/A3h4i/AtgjNLzB7mytRF26CbcegzNUK1tVED2COxgVSvSkuh0Gy/xJxqQFETWt1CdnL2P5YG+svTfD6pbASowsQZMEapX8p6QeCAcoY7p/+E0xd+HOt3uPV/W7FUFwKHQGcPAHp2H82DlNxSVKuVtShZSJ6dlxrxnXacPMXW6sI7q83qTtq27TCyq12mU8Yd4o95tlOchFWYkoUA8wYpgZUofJC38ygHGgAleGcL3iMPhg5a06oCl6tz216IQAMn52RxEm2roSoJtMWOu/SSzSEuzBlVmJJq+M6UbF1lF57/FPKQoU6xNhmFs1pac15LNzqbdcB+jTLpI3dIVF85Wqr6WyEj4yk7K/uT2kpYr2ws7jeSyQmgzoKJSIcDkhEvw62v+BAVxyNGxmtNo184GdOoTxYqv6OP44TkjRleGO5D4vJv+z20zvnZvyU1IDjx9DBaOqqM/DPU9Ze7lvh2FtChMltL1bZARfGDxhk8+QDRV1kauy0enAap2x+iCJwWQ3eUJ3bmlLJJFlv3sQULK2SL7vb5Ft2D/TmAdXZIG7zUWqJ6G0Tbos9uSFjy6qJP8leWFxlnNBLudOJJ
 ZSXZT6YY
 ZyQZRdfodk39nAXtZB8sQ7DGpCS/2BMMmLbIMPkbhErklKd4C597OqTkgmO2uCwCmv54St+Y2+n38Pj1Mbvb2f7uRTONV2X4jcGogjRU0gw9siYw5Su08JYdbaOdXbIAOL4NaXi83+5zHsXfwjXPTFqI9bd+gqSoUw9fuZdj2iz+Nh0CFJEne8VakqicuHD4CoOF7UaXb4jSRU8DMxqI5bqV2+NQ0zoh5kyylIiLKSK6BPj2S8Us58YEkCw4cQJHvMmz+aXyCvUcfZQlkDotYoyZ/618qmeFpmObDT0ZsxaFIoNYrorPH4ojM4Ksr+CNfFuCdQB7Q2vn8+HusmC1kq7F9Dz7Jmg5Ukk7WObnQc2mqONAHQBcOFrgQmXSDnh3iKjjts9wana+ScBocexycv4HDlZvDLMFCkf3nUu74xaQX3IS99dz6KZfr1MPn+c1eDi8cGScZGYtDWCm7na0RzjC+jmfl0yJJER6CDWZKnHfozlYWNEBuPgJvTVK0O46CDs5NepxDEtC04wjgvloS9jeIGT7jWRtqq/P+TCGmT/DsoutW1BotZvf16wWD8i3KSCI56n6YE8JF2Hqz6ZXvmt62N0zekA2tpeaVqFH4csoya+YWg1MleNxm5Y05asnyTXjmjxv0/rRSCMq8Nb782/EdfAoXwxoTctcKZ9EtkzZhsFZ0silP67yyrlnDy+Jv1LC1bCaLnlDiI0C/sYQBbpUmuKviUEgn9E7sKGUlbjuCWlRZ4p+0Ao1N2852DMmzkvve/QoybXRavQSNFaDn/B5guiKZ1BfbR5p2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the DPC Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

DPC Control is now saved whenever the OS has DPC control, i.e. the host
bridge has native_dpc set, rather than only after the DPC service binds
to the port. Reserve the register in pci_reserve_dpc_state(), called
from pci_dpc_init(), only if native_dpc is set, and save and restore it
only if it was reserved.

PCI Firmware r3.3, Table 4-6, bit 7 says the OS must not modify DPC
unless firmware granted it control of DPC. Until now, DPC Control was
only saved once the DPC service bound to the port, since dpc_probe()
allocated the save buffer. The store has to be complete before device
setup finishes, so check the grant itself instead. native_dpc is final
before any device below the host bridge is enumerated.

Key the save and restore paths off dev->dpc_cap rather than
pci_is_pcie(). The old code relied on the save buffer existing only when
the capability did, and the store has no per-capability entry to check.

Signed-off-by: David Matlack <dmatlack@google.com>
---
This patch should be applied after commit b7e91bf93854 ("PCI/portdrv:
Bind DPC service based on host_bridge->native_dpc") in the PCI tree's
aer branch. Without that commit, the DPC service can also bind on ports
where the OS owns AER but not DPC. DPC Control is not saved on those
ports, so DPC is left disabled after the port is reset, e.g. during
error recovery.

 drivers/pci/pcie/dpc.c | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index 2b779bd1d861..1cf683ef813d 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -45,34 +45,20 @@ static const char * const rp_pio_error_string[] = {
 
 void pci_save_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_read_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, cap);
+	pci_saved_config_save_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 void pci_restore_dpc_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
-
-	if (!pci_is_pcie(dev))
+	if (!dev->dpc_cap ||
+	    !pci_saved_config_reserved(dev, dev->dpc_cap + PCI_EXP_DPC_CTL))
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_DPC);
-	if (!save_state)
-		return;
-
-	cap = (u16 *)&save_state->cap.data[0];
-	pci_write_config_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL, *cap);
+	pci_saved_config_restore_word(dev, dev->dpc_cap + PCI_EXP_DPC_CTL);
 }
 
 static DECLARE_WAIT_QUEUE_HEAD(dpc_completed_waitqueue);
@@ -400,6 +386,19 @@ static irqreturn_t dpc_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void pci_reserve_dpc_state(struct pci_dev *pdev)
+{
+	/*
+	 * The OS may only modify DPC Control if firmware granted it control of
+	 * DPC (PCI Firmware r3.3, Table 4-6), so only save and restore it then.
+	 */
+	if (!pci_find_host_bridge(pdev->bus)->native_dpc)
+		return;
+
+	pci_saved_config_reserve(pdev, pdev->dpc_cap + PCI_EXP_DPC_CTL,
+				 sizeof(u16));
+}
+
 void pci_dpc_init(struct pci_dev *pdev)
 {
 	u16 cap;
@@ -408,6 +407,8 @@ void pci_dpc_init(struct pci_dev *pdev)
 	if (!pdev->dpc_cap)
 		return;
 
+	pci_reserve_dpc_state(pdev);
+
 	pci_read_config_word(pdev, pdev->dpc_cap + PCI_EXP_DPC_CAP, &cap);
 	if (!(cap & PCI_EXP_DPC_CAP_RP_EXT))
 		return;
@@ -499,7 +500,6 @@ static int dpc_probe(struct pcie_device *dev)
 		 FLAG(cap, PCI_EXP_DPC_CAP_SW_TRIGGER), pdev->dpc_rp_log_size,
 		 FLAG(cap, PCI_EXP_DPC_CAP_DL_ACTIVE));
 
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_DPC, sizeof(u16));
 	return status;
 }
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


