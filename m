Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B96A5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nbifmv27
Received: by kanga.kvack.org (Postfix)
	id 121506B05C3; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F8BB6B05C4; Tue, 15 Dec 2026 16:54:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00E616B05C5; Tue, 15 Dec 2026 16:54:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8A0A6B05C3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:31 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1B7C4806E6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:31 +0000 (UTC)
X-FDA: 85547571942.15.9C29413
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4AC068000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nbifmv27;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3FLchawgKCGkKTHaSHJRNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--dmatlack.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3FLchawgKCGkKTHaSHJRNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371669;
	b=Ui9cOd38AgDcJcbdKR/y/DQ2Op5eoQCNUKq4kCW58w9JpDtstxOrl1sgRRpmIT++h77M/T
	q+IzGci24XqLJLGwlUcJs0CwM/oQ8QSbitd0uu6pMkIUlWoZpIa46LnLqXPDL+wNPhIRG1
	CGk0Ho6Jtw9Uq96NszpeWS6KT4jwtN8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZL/lRTsynM3TpjJUvqwDfk3Gsp4IhPxBqJweg6ROGRo=;
	b=hTUAEfxF6xSsOWKO7kK4fAGUBJvUpW0NY+gW8IBvOLbANFgnb7SfObO8496JVk//vRcM1n
	YBGpPlhnSbzJVztO5hRKo5xxw48G1YMbVvZ2/UcR4TSUscozhxjLazAl0FKcbClYt3GjU2
	4iP8SAuHB6GzpP8IlXxTTVER6INBgss=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nbifmv27;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf30.hostedemail.com: domain of 3FLchawgKCGkKTHaSHJRNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--dmatlack.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3FLchawgKCGkKTHaSHJRNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--dmatlack.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862b2e1885cso1417737a34.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371668; x=1797976468; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL/lRTsynM3TpjJUvqwDfk3Gsp4IhPxBqJweg6ROGRo=;
        b=nbifmv27GsdGzKLb9JNQhVbKtPM9I78P+y5rkBS3QPV4gyWz35fKWYI25rcQNSylrO
         rdnV2f7//CyFdYQHNjjuwUjWqnonRGcmw1iSgWGPUgGWvZdghS4PK0HBxjJiZ1OvHrg3
         nibp7DYtaQPGz5C+WYnO4bHTxubJy0ZayyK6MxFK4lr73G4OiA7RlsKNZ3EwvSlWycl4
         gJr9XbVNarsEOfZBwP5rfmzM9uTgm4NL8FJZTTkGkvrENHiI4LrS7sT2mxkt2d2IqzYK
         JJIUyEqnHZWbnb8co0yD6yt7rwK0OknOOqCqzJ/7vt6YniNXcXq59NYZWe4jpQkwuNhn
         K4+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371668; x=1797976468;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL/lRTsynM3TpjJUvqwDfk3Gsp4IhPxBqJweg6ROGRo=;
        b=uNQOnlHlhtsXradmVN7zvXdgta9+6ck6cGSTxj2a0o/tsZK1Qh34lcx0pxODYYXRH0
         1HevTipxF9Boyq1HnMNJ95vaad4HXrlv4YYsrPNr3FxOtVzirUDp9lYOqZbD7Jc+5pyN
         plgW3tkpDrJdDYLLZBIuj2LsgijndEn6A8R762Om8XCEPv2Ko6VAPN93NoooBMF/Pp7M
         WIikuDQlYKp2wYtdCOlBNULK4btqMxD4DWqrAr+2UjUOIga2gA7UziDB0r6FsbfJTzps
         GJhXxq/Y/gSgJLbfMj4ku90V48MsqcdEdylrzuAnSeT4xbfYZGSTueQuM7NUat8zcou4
         8YUg==
X-Forwarded-Encrypted: i=1; AL+hErFbD7KpmkqnxxarJKLFE9GxAcw3Fyxdr6cmSHPVHvzKfVr9jjXSwNVBfgIReaxx4IG2C6XPAmv4pg==@kvack.org
X-Gm-Message-State: AB4q+uHI9+/7D094o4wugnEBRY40MpME0t8N7nuN/0iXPHFpPUUl63se
	2odnepuXrfQ1O3kN4b8BSqWY5lpjFrEm2EBnogX4LBhJKSJiS3MtaX7un2nmjJs/FPDQUME7nCR
	vX/8v6K4RiFvMHQ==
X-Received: from jaqj18.prod.google.com ([2002:a02:cc72:0:b0:608:c2f0:a34d])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c5d3:20b0:71c:81f7:44ae with SMTP id 006d021491bc7-71ff384ca91mr57901eaf.36.1797371668266;
 Tue, 15 Dec 2026 13:54:28 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:03 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-18-dmatlack@google.com>
Subject: [PATCH v3 17/20] PCI/VC: Save VC state in the saved config store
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
X-Stat-Signature: baxkadr71qgqgx9cziqnnt19137oda7a
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4AC068000F
X-HE-Tag: 1797371669-494583
X-HE-Meta: U2FsdGVkX1/y4b3acwvMlKY4G/dYKHougd7UJCkhgjR9VMtSzMUixpnxORPPYLn+YI3L877mAC8oxmB+UB/BA6PMW29WcNK1lmvomFbjxy6Sd1AZplS9wobC+gBFQzeokM+nzpA+4Bl+xy4O9LSHW2A8TCGmcBonIEZhlevcVbvjQBxqxFhviJ20g+7qVKohmU0sLK6RDxEfGzPW+DlvjaRZIrelZVX9YklqTjh6gIbZqy2ZBcmyCAx7w1r74WaMzXd4gxqnZIQENjZnyUXbTMN+ev6UfsmCZXUvkV6T0r2u/X92fxwsaONPGSCm1wtD2MUpYCP6b10nfD3hFjxdQGRO3JGxLBzUi6eFLptq1qccZrzFlXIG6NfwK0Qo9Mr8uo4/Tw5hJc3wz92P3DLBrgIGeQ7UF8Hrj0WxXvopeFxEB0kNNheqGmhwSzbqe8s/uF7ER+WTTm3/F/PZXvVsV/1YtjFIuaSL0nWTXCt8I1EsDcwzkZXPq9yhaQwtAz06wQYXaFFLha8DOv8eks9lOQoC5YvJr5k1Ovnykn7l+z9wpTIhehAaCnIxpAxf32OuAV4SSMkUDFdFyzsKC4ny7uDeNQUQbX8L22Wj8YXRwmLUZNK251mJs+aTxKyY+lZx7TIDBRJjsTFZg9a0whkCC+7FY9ZV6EFoELqS0aGThDcNtLCb+4FSFXZveTJTLvG4Bn0VsRXj5NqEzhlWcg5oT2sU9NQDgsPBlcChf81L/wgcPVvQ2nqVi0Pn3kvTNcXzU3I+xrXINdwgdSsOYVkEpCJgQum2uZjNDBNDRvBAaC0iYTY9GgTeUOmDTwbQEBI6ZjNjE7P8AODaZGg2bW9Pr8Aqc5AATb4zxlI1mdnd2f3PPANOmWeAJlsC9NWvdCUUmlT4iuDNp9fgj8AGttvBBxKd32Xi7Rin+1qV5heoxiozo49++UoenT9ukRucWfOORzZpuCqeLmhSXvGoU3T
 We388s5n
 5i3Rv6FfQDFrCrqFoW+SRIM49sXqrH7r63HRuzSrj7j8lIh+tBqzGi3ilIL3nYOjlZfZObT17R7LkI4t72UXTXwf0Oo9ybwbGIrWlE9Dxylfh48t6r5dnDhTtZE7dm3ougCjDEUzC8Hd92gqT2PkczeJ2Iq7TH6nPbSFsHzQZ/buKFTyR4Zsvm14y/Xr9wNQDNm+7F9HnJAtzu7I0vIhA87FRNawM4UlAE7VL7vEIbE3p6tN0V8Oc3+jKlXj8wyN8pGw9l2UJir9fyJZvvxLnldackP1pdceIdToiPh5HuaXSIlo4jP3VCeCFwahHTd7KBnevkjMrskg9e8NgCO+qI59Ozz6rbJqIxnvUuFxTgf0o0lk14M15hb22xUiyUs1A0CiMWFleQ6gbg0NzfNUmCoc7r5yZuqYWb4pjZWBNKCpv1/4YGYEUpKUSRp0gcvKzd0do1FESaCzSKOA9SLI3TpxQDCmQk6wjwK5u0CerPWjpJjrq7uM367FyKO2te/HQfNY9InH+mYOtBhgQZad85hfOOpoz5NZLj9zQH4PprbGcmRcL6OdJQ2pxcXE4GwTv2TN6hFV7tgPlnVMP+hUCrgadi4peC9ExmaN5yTGeRNL8wsqaCkjbMQlU5oC0caP1pzIaa4039rPbetw8Fg9ACQuJsH0oD2wfGQf1PkPsD0mYFzNvvVAbzO2PxgcXBlFAvwxO8+KFdob7nEA9KHhkNGjq33niEvXcxE2qrdHcsg4op1uuTMNcPrfWpQgVbWpV/+P0RjuIhKSqCyQQri7v9bpwkszJWPifbbBrq1yayo9V13X06oBbcL/UZchwmnC43GCl/xD0+Dyy5KvlaE/xMMRoRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the Virtual Channel registers, including the VC and Port
Arbitration Tables, through the per-device saved config store instead
of a private pci_cap_saved_state buffer.

Walking VC configuration space is complicated, so sizing, saving and
restoring it were all folded into pci_vc_do_save_buffer() to guarantee they
agreed on the buffer layout. Keep the walk shared: because the store is
addressed by configuration space offset, the three passes now only have
to agree on which registers exist, not on where each one lands in a
buffer. This removes the size-pass return value and the buffer cursor;
rename the function to pci_vc_do_saved_config().

Rename pci_allocate_vc_save_buffers() to pci_reserve_vc_state(), and
pci_allocate_cap_save_buffers() to pci_reserve_cap_state(), and make
pci_save_vc_state() void, since none of them allocates anything now.

pci_save_state() therefore no longer fails with -ENOMEM when the VC state
cannot be saved, and the messages for a missing or mis-sized save buffer
go away. A failure to allocate the store is reported once during device
setup instead. Drop the capability names from vc_caps[], which were only
used in those messages.

The arbitration table offsets and sizes come from the device, so what it
reports later need not match what was reserved during setup. Save or
restore a table only if all of it was reserved, so that hardware is only
asked to reload the VC Arbitration Table if it was actually restored, as
before. Likewise, restore a VC Resource Control register only if it was
reserved.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c   |  10 +-
 drivers/pci/pci.h   |   6 +-
 drivers/pci/probe.c |   4 +-
 drivers/pci/vc.c    | 240 +++++++++++++++++++++++---------------------
 4 files changed, 135 insertions(+), 125 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f1f204e04aac..8ab5acf4f3ea 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2014,7 +2014,9 @@ int pci_save_state(struct pci_dev *dev)
 	pci_save_ptm_state(dev);
 	pci_save_tph_state(dev);
 	pci_save_acs_state(dev);
-	return pci_save_vc_state(dev);
+	pci_save_vc_state(dev);
+
+	return 0;
 }
 EXPORT_SYMBOL(pci_save_state);
 
@@ -3787,17 +3789,17 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
 }
 
 /**
- * pci_allocate_cap_save_buffers - allocate buffers for saving capabilities
+ * pci_reserve_cap_state - reserve room to save capability registers
  * @dev: the PCI device
  */
-void pci_allocate_cap_save_buffers(struct pci_dev *dev)
+void pci_reserve_cap_state(struct pci_dev *dev)
 {
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
 	pci_reserve_ltr_state(dev);
 	pci_reserve_aspm_l1ss_state(dev);
 	pci_reserve_acs_state(dev);
-	pci_allocate_vc_save_buffers(dev);
+	pci_reserve_vc_state(dev);
 }
 
 void pci_free_cap_save_buffers(struct pci_dev *dev)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 579f32a86e98..f41812d1bd48 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -259,7 +259,7 @@ struct pci_cap_saved_state {
 	struct pci_cap_saved_data	cap;
 };
 
-void pci_allocate_cap_save_buffers(struct pci_dev *dev);
+void pci_reserve_cap_state(struct pci_dev *dev);
 void pci_free_cap_save_buffers(struct pci_dev *dev);
 int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size);
 int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
@@ -374,9 +374,9 @@ void pci_vpd_init(struct pci_dev *dev);
 extern const struct attribute_group pci_dev_vpd_attr_group;
 
 /* PCI Virtual Channel */
-int pci_save_vc_state(struct pci_dev *dev);
+void pci_save_vc_state(struct pci_dev *dev);
 void pci_restore_vc_state(struct pci_dev *dev);
-void pci_allocate_vc_save_buffers(struct pci_dev *dev);
+void pci_reserve_vc_state(struct pci_dev *dev);
 
 /* PCI /proc functions */
 #ifdef CONFIG_PROC_FS
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 39e2e0ef75cc..0ea5242fc6c6 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2673,8 +2673,8 @@ static void pci_init_capabilities(struct pci_dev *dev)
 	pci_msi_init(dev);		/* Disable MSI */
 	pci_msix_init(dev);		/* Disable MSI-X */
 
-	/* Buffers for saving PCIe and PCI-X capabilities */
-	pci_allocate_cap_save_buffers(dev);
+	/* Room to save PCIe, PCI-X, LTR, L1SS, ACS and VC state */
+	pci_reserve_cap_state(dev);
 
 	pci_imm_ready_init(dev);	/* Immediate Readiness */
 	pci_pm_init(dev);		/* Power Management */
diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index 5b507207d56d..2f671ac285f9 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -16,25 +16,74 @@
 
 #include "pci.h"
 
+/* What to do with the registers of a VC capability */
+enum pci_vc_op {
+	PCI_VC_RESERVE,		/* Reserve room to save them */
+	PCI_VC_SAVE,		/* Copy them into the saved config store */
+	PCI_VC_RESTORE,		/* Write the saved values back */
+};
+
 /**
- * pci_vc_save_restore_dwords - Save or restore a series of dwords
+ * pci_vc_do_word - Reserve, save, or restore a word
+ * @dev: device
+ * @pos: config space position
+ * @op: what to do with it
+ *
+ * Return: 0 on success, negative errno otherwise.
+ */
+static int pci_vc_do_word(struct pci_dev *dev, int pos, enum pci_vc_op op)
+{
+	switch (op) {
+	case PCI_VC_RESERVE:
+		return pci_saved_config_reserve(dev, pos, sizeof(u16));
+	case PCI_VC_SAVE:
+		pci_saved_config_save_word(dev, pos);
+		break;
+	case PCI_VC_RESTORE:
+		if (!pci_saved_config_reserved(dev, pos))
+			return -ENOENT;
+
+		pci_saved_config_restore_word(dev, pos);
+		break;
+	}
+
+	return 0;
+}
+
+/**
+ * pci_vc_do_dwords - Reserve, save, or restore a series of dwords
  * @dev: device
  * @pos: starting config space position
- * @buf: buffer to save to or restore from
- * @dwords: number of dwords to save/restore
- * @save: whether to save or restore
+ * @dwords: number of dwords
+ * @op: what to do with them
+ *
+ * Return: 0 on success, negative errno otherwise.
  */
-static void pci_vc_save_restore_dwords(struct pci_dev *dev, int pos,
-				       u32 *buf, int dwords, bool save)
+static int pci_vc_do_dwords(struct pci_dev *dev, int pos, int dwords,
+			    enum pci_vc_op op)
 {
 	int i;
 
-	for (i = 0; i < dwords; i++, buf++) {
-		if (save)
-			pci_read_config_dword(dev, pos + (i * 4), buf);
+	if (op == PCI_VC_RESERVE)
+		return pci_saved_config_reserve(dev, pos, dwords * sizeof(u32));
+
+	/*
+	 * The device supplies the table offsets and sizes, so what it reports
+	 * now may not match what was reserved during setup, e.g. if it is no
+	 * longer responding. Save or restore all of the table, or none of it.
+	 */
+	for (i = 0; i < dwords; i++)
+		if (!pci_saved_config_reserved(dev, pos + i * sizeof(u32)))
+			return -ENOENT;
+
+	for (i = 0; i < dwords; i++, pos += sizeof(u32)) {
+		if (op == PCI_VC_SAVE)
+			pci_saved_config_save_dword(dev, pos);
 		else
-			pci_write_config_dword(dev, pos + (i * 4), *buf);
+			pci_saved_config_restore_dword(dev, pos);
 	}
+
+	return 0;
 }
 
 /**
@@ -173,13 +222,17 @@ static void pci_vc_enable(struct pci_dev *dev, int pos, int res)
  * @dev: device
  * @pos: starting position of VC capability (VC/VC9/MFVC)
  * @res: VC resource number, ie. VCn (0-7)
- * @ctrl: saved VC Resource Control Register
  */
-static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
-				    u32 ctrl)
+static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res)
 {
 	int ctrl_pos = pos + PCI_VC_RES_CTRL + (res * PCI_CAP_VC_PER_VC_SIZEOF);
-	u32 tmp;
+	u32 ctrl, tmp;
+
+	/* Skip it if setup did not reserve it, e.g. the VC count changed */
+	if (!pci_saved_config_reserved(dev, ctrl_pos))
+		return;
+
+	ctrl = pci_saved_config_get_dword(dev, ctrl_pos);
 
 	/*
 	 * For an FLR case, the VC config may remain.  Preserve enable bit,
@@ -200,34 +253,23 @@ static void pci_vc_restore_res_ctrl(struct pci_dev *dev, int pos, int res,
 }
 
 /**
- * pci_vc_do_save_buffer - Size, save, or restore VC state
+ * pci_vc_do_saved_config - Reserve, save, or restore VC state
  * @dev: device
  * @pos: starting position of VC capability (VC/VC9/MFVC)
- * @save_state: buffer for save/restore
- * @save: if provided a buffer, this indicates what to do with it
+ * @op: what to do with the registers found along the way
+ *
+ * Walking Virtual Channel config space is complicated, so reserving, saving
+ * and restoring it are all driven from one function to reduce code and
+ * guarantee that they agree on which registers are involved.
  *
- * Walking Virtual Channel config space to size, save, or restore it
- * is complicated, so we do it all from one function to reduce code and
- * guarantee ordering matches in the buffer.  When called with NULL
- * @save_state, return the size of the necessary save buffer.  When called
- * with a non-NULL @save_state, @save determines whether we save to the
- * buffer or restore from it.
+ * Return: 0 on success, negative errno otherwise.
  */
-static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
-				 struct pci_cap_saved_state *save_state,
-				 bool save)
+static int pci_vc_do_saved_config(struct pci_dev *dev, int pos,
+				  enum pci_vc_op op)
 {
 	u32 cap1;
 	char evcc, lpevcc, parb_size;
-	int i, len = 0;
-	u8 *buf = save_state ? (u8 *)save_state->cap.data : NULL;
-
-	/* Sanity check buffer size for save/restore */
-	if (buf && save_state->cap.size !=
-	    pci_vc_do_save_buffer(dev, pos, NULL, save)) {
-		pci_err(dev, "VC save buffer size does not match @0x%x\n", pos);
-		return -ENOMEM;
-	}
+	int i, ret;
 
 	pci_read_config_dword(dev, pos + PCI_VC_PORT_CAP1, &cap1);
 	/* Extended VC Count (not counting VC0) */
@@ -243,16 +285,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 	 * therefore save/restore it first, as only VC0 should be enabled
 	 * after device reset.
 	 */
-	if (buf) {
-		if (save)
-			pci_read_config_word(dev, pos + PCI_VC_PORT_CTRL,
-					     (u16 *)buf);
-		else
-			pci_write_config_word(dev, pos + PCI_VC_PORT_CTRL,
-					      *(u16 *)buf);
-		buf += 4;
-	}
-	len += 4;
+	ret = pci_vc_do_word(dev, pos + PCI_VC_PORT_CTRL, op);
+	if (ret)
+		return ret;
 
 	/*
 	 * If we have any Low Priority VCs and a VC Arbitration Table Offset
@@ -278,21 +313,20 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 			/* Fixed 4 bits per phase per lpevcc (plus VC0) */
 			size = ((lpevcc + 1) * vcarb_phases * 4) / 8;
 
-			if (size && buf) {
-				pci_vc_save_restore_dwords(dev,
-							   pos + vcarb_offset,
-							   (u32 *)buf,
-							   size / 4, save);
+			if (size) {
+				int off = pos + vcarb_offset;
+
+				ret = pci_vc_do_dwords(dev, off, size / 4, op);
+				if (ret)
+					return ret;
+
 				/*
 				 * On restore, we need to signal hardware to
 				 * re-load the VC Arbitration Table.
 				 */
-				if (!save)
+				if (op == PCI_VC_RESTORE)
 					pci_vc_load_arb_table(dev, pos);
-
-				buf += size;
 			}
-			len += size;
 		}
 	}
 
@@ -325,122 +359,96 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
 
 			size = (parb_size * parb_phases) / 8;
 
-			if (size && buf) {
-				pci_vc_save_restore_dwords(dev,
-							   pos + parb_offset,
-							   (u32 *)buf,
-							   size / 4, save);
-				buf += size;
+			if (size) {
+				int off = pos + parb_offset;
+
+				ret = pci_vc_do_dwords(dev, off, size / 4, op);
+				if (ret)
+					return ret;
 			}
-			len += size;
 		}
 
 		/* VC Resource Control Register */
-		if (buf) {
+		if (op == PCI_VC_RESTORE) {
+			pci_vc_restore_res_ctrl(dev, pos, i);
+		} else {
 			int ctrl_pos = pos + PCI_VC_RES_CTRL +
-						(i * PCI_CAP_VC_PER_VC_SIZEOF);
-			if (save)
-				pci_read_config_dword(dev, ctrl_pos,
-						      (u32 *)buf);
-			else
-				pci_vc_restore_res_ctrl(dev, pos, i,
-							*(u32 *)buf);
-			buf += 4;
+				       (i * PCI_CAP_VC_PER_VC_SIZEOF);
+
+			ret = pci_vc_do_dwords(dev, ctrl_pos, 1, op);
+			if (ret)
+				return ret;
 		}
-		len += 4;
 	}
 
-	return buf ? 0 : len;
+	return 0;
 }
 
-static struct {
-	u16 id;
-	const char *name;
-} vc_caps[] = { { PCI_EXT_CAP_ID_MFVC, "MFVC" },
-		{ PCI_EXT_CAP_ID_VC, "VC" },
-		{ PCI_EXT_CAP_ID_VC9, "VC9" } };
+static const u16 vc_caps[] = {
+	PCI_EXT_CAP_ID_MFVC,
+	PCI_EXT_CAP_ID_VC,
+	PCI_EXT_CAP_ID_VC9,
+};
 
 /**
- * pci_save_vc_state - Save VC state to pre-allocate save buffer
+ * pci_save_vc_state - Save VC state to the saved config store
  * @dev: device
  *
  * For each type of VC capability, VC/VC9/MFVC, find the capability and
- * save it to the pre-allocated save buffer.
+ * save it to the saved config store.
  */
-int pci_save_vc_state(struct pci_dev *dev)
+void pci_save_vc_state(struct pci_dev *dev)
 {
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(vc_caps); i++) {
-		int pos, ret;
-		struct pci_cap_saved_state *save_state;
+		int pos = pci_find_ext_capability(dev, vc_caps[i]);
 
-		pos = pci_find_ext_capability(dev, vc_caps[i].id);
 		if (!pos)
 			continue;
 
-		save_state = pci_find_saved_ext_cap(dev, vc_caps[i].id);
-		if (!save_state) {
-			pci_err(dev, "%s buffer not found in %s\n",
-				vc_caps[i].name, __func__);
-			return -ENOMEM;
-		}
-
-		ret = pci_vc_do_save_buffer(dev, pos, save_state, true);
-		if (ret) {
-			pci_err(dev, "%s save unsuccessful %s\n",
-				vc_caps[i].name, __func__);
-			return ret;
-		}
+		pci_vc_do_saved_config(dev, pos, PCI_VC_SAVE);
 	}
-
-	return 0;
 }
 
 /**
- * pci_restore_vc_state - Restore VC state from save buffer
+ * pci_restore_vc_state - Restore VC state from the saved config store
  * @dev: device
  *
  * For each type of VC capability, VC/VC9/MFVC, find the capability and
- * restore it from the previously saved buffer.
+ * restore it from the saved config store.
  */
 void pci_restore_vc_state(struct pci_dev *dev)
 {
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(vc_caps); i++) {
-		int pos;
-		struct pci_cap_saved_state *save_state;
+		int pos = pci_find_ext_capability(dev, vc_caps[i]);
 
-		pos = pci_find_ext_capability(dev, vc_caps[i].id);
-		save_state = pci_find_saved_ext_cap(dev, vc_caps[i].id);
-		if (!save_state || !pos)
+		if (!pos)
 			continue;
 
-		pci_vc_do_save_buffer(dev, pos, save_state, false);
+		pci_vc_do_saved_config(dev, pos, PCI_VC_RESTORE);
 	}
 }
 
 /**
- * pci_allocate_vc_save_buffers - Allocate save buffers for VC caps
+ * pci_reserve_vc_state - Reserve room for VC capability registers
  * @dev: device
  *
- * For each type of VC capability, VC/VC9/MFVC, find the capability, size
- * it, and allocate a buffer for save/restore.
+ * For each type of VC capability, VC/VC9/MFVC, find the capability and
+ * reserve room to save every register it needs.
  */
-void pci_allocate_vc_save_buffers(struct pci_dev *dev)
+void pci_reserve_vc_state(struct pci_dev *dev)
 {
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(vc_caps); i++) {
-		int len, pos = pci_find_ext_capability(dev, vc_caps[i].id);
+		int pos = pci_find_ext_capability(dev, vc_caps[i]);
 
 		if (!pos)
 			continue;
 
-		len = pci_vc_do_save_buffer(dev, pos, NULL, false);
-		if (pci_add_ext_cap_save_buffer(dev, vc_caps[i].id, len))
-			pci_err(dev, "unable to preallocate %s save buffer\n",
-				vc_caps[i].name);
+		pci_vc_do_saved_config(dev, pos, PCI_VC_RESERVE);
 	}
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog


