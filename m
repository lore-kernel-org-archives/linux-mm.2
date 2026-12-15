Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80B6C606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p1E/kfzC
Received: by kanga.kvack.org (Postfix)
	id 825746B05B9; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FCE16B05BA; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C5AC6B05BB; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 13E796B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5808C40625
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:22 +0000 (UTC)
X-FDA: 85547571564.11.EB4D951
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8CFFC4000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="p1E/kfzC";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3C7chawgKCGABK8RJ8AIEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--dmatlack.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3C7chawgKCGABK8RJ8AIEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371660;
	b=y7UwiNbNWxAaGLUUxt4P3JR2PwdyGJKm4DTyqhBAH2hxq6Mgz+5LU4IXyLP/VSxmPrlo0p
	5iokurLh8opBBQJbt2aZhzfTU1atF69BZGQDIa/oI7X69RszXkhuZ0UE0dAMwYy3vqf7XK
	0gGX5hrLMiRLyJRg3h6qYZ7o5lJ64xY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
	b=M2hV7t4g0SlYZiLO+HGeyCXmucNlMzHL4tUdHxtujfHN9f4F+omxS+SgvWcG4QGr+bKwI9
	zfdJOnjQrmwXhFx7yzRHTFiBgetU3AJktrY8ZHQsLUlBQzrDYfO7JDgZdjTo+e2cM2NVUa
	1invk1vjpBStJC2qWAa5rSOBQzx9Ock=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="p1E/kfzC";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3C7chawgKCGABK8RJ8AIEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--dmatlack.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3C7chawgKCGABK8RJ8AIEMMEJC.AMKJGLSV-KKIT8AI.MPE@flex--dmatlack.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-847e2926d94so1395777a34.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371659; x=1797976459; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=p1E/kfzCndszromB3R+xuzmrqE4vQNpEne7TzjaxZiwGNMmU1PUDMYYJqNETkrmkW2
         yPQLsbmzgqPJKMbLpn+4qwCmOqw76S/8YF6ngbDKXxlFBNtBqXXAESZ6RAV5cfPIbfzU
         YUSv3RqNlAFIsYRIbUjZdR/rHpMYG/m4V0qScGmhHBDtiwjv1cf0SXjqLtunNxHnOaTU
         A5tPNElYPytkg4wCnGLUSZ9mbH4+GfmdRgHMQaTel+cDWWjFJtMPFUhdlB9mC1jazl7Y
         aiw2KBaaxTN/88YAiImZg2Af8sMOArxZ+Zghts6Q/EiSixFS/9WYVcr7JoigSpBS4Zx9
         IVtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371659; x=1797976459;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=1Gb7CFava3cOxavyrSs247fnNy6i0igkkp4dFPg7cQWZYENnS3niVPdPCFjJFlmld5
         TVNb3fqyCcVmVwvB675vPF/c7QLmkAqxMwLdmjMtzwp7dnJBXNiB5V4T+OmWPESPfCxK
         q/R8TohzfvZNZwKfTwSiCc5+vSD5G9NwoKW2xliefSQD5deL0jsknOrQYjTbc1qRBTXn
         Ah/MKGTSsNk/aHJbf4kNlB62g2OOOG3B+/m1QFlctzgj1cZrVcSRD5G8n7WaoDCjo6U8
         vzc/Gb2iMWTrXghQDYOQxCA6GYIK3wAPC07f/WyZ8WTzxnss6PKtMjPh2SIBS4aKu9a9
         azRA==
X-Forwarded-Encrypted: i=1; AL+hErEuS5f0k3c1mwa4gofHiry5Tgx4oKLsKAmnNrztyprj3a13Kts1griMbxhWqd3iEa55y0sQrq3n7g==@kvack.org
X-Gm-Message-State: AB4q+uHSHiLZ2PDx7ZdMOA6ZLtcfY9kYi0T1Ov9o1AQ9KbcixuOC1Res
	AYjoU4NWoGS+2woJhn6k++ySHxDqBXWoTn9QCFBunBjgPPVVPYp5CW8YfIbRvNAIm60BC1lclqW
	ET1BWxZHVrVSQgA==
X-Received: from iocou32-n2.prod.google.com ([2002:a05:6602:c320:20b0:9e0:f302:3530])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4207:b0:71b:2e57:16ee with SMTP id 006d021491bc7-71f6d180e11mr404002eaf.64.1797371659346;
 Tue, 15 Dec 2026 13:54:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:55 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-10-dmatlack@google.com>
Subject: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config store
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8CFFC4000A
X-Stat-Signature: cdnenbigsdtobipm55x5c5z1xi7q6wro
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371660-408336
X-HE-Meta: U2FsdGVkX1+w4SxBivV29weqKpyYbCTijx4TJp1jeVpXY06KHBmo6RH/CbILTjvcWOvZQvzbBldNslWfA3c5MpMYU1SlX8xnL8Wj/LzldXdPi/b+/vKAEOWsdCgdJ8YJ/pQPGRIJ0H6K5hB3FXykf04K5RdWqjhZD3ZTDfAJxUdHZbHogcnukcxg11ERY9MkKHsxNnkFZCM3jyTZ1rOgPvDdIXUpkXSyV18fAcdErjxg09qAkZ+fhVoW4HprzUXVRw8c9QpA9PkDTo3X1cfCvXTkVjxuwOTgdIcxSK8Y28mofznmkFX04SI6kamrzmzCcacysJ0LROyu2i7G8bARzCjLgAaC2K54V/jZvMzXlsgXJg9zIYq7exL0ZQPlAm+oXOFbt3I3Jg7gUW0SKWGAaI9xCGyT4dRcGnrzHgLJ0EoC53QZu+Wohy5Yf6d9BO4o8vSuIW8vfOG+IwZxNBv6nTcNV7kBax02KwG/7WKDaawb0lYkGVBEIOA5mQSpTreM9aay9ajt9LPOCHCHFP2MU3FLvQe4FqxaXOXS1iQ4/tQ69ELboEt8+D06oIKv2pSPN8d1xqrxExRkeejiNPd8FEdAu42nwc8EvfO2ljhAhAT9ink6J+RG+kxAMS90yq1ktMTreOlY/7OqSj0sCGEFMlcpMKagcQxNmBKHgRaIXG7jTIDj8pank+oc2RlIfQZnfF57SHiaU542PceKWDIXGZ0D8STNqrAwBJTLj2pZH/bJMAiW5vOQatdpmhWPf49FORkJNP51n9dXP1o2I34NMtrHyLBQxTk3XQM55L4zYbMgEyjYu+x2aU2yDSbbK+w0/4Jta+/XSaLkE/7iqcjlS/ZCgHAoyySR95g8mFq8UagwOZPErf5r1kRoNtIALJ+hvk4kZPgB08momu+NhtJ5+LOsG1WfyHNCgATxyOiIbNd5mgORa+rbx953QguQFj8zLBod4oCrr07ZQUt1qzF
 h1FAxjk0
 o9I+r2hf2X8FUVNQ3gfR6ruZL62E4u2SP8j1a7o7+9kUqKWsUi84kLFi0nmTJk8TK7tFiqj1DR0ZcK1z97UNZ1unHHg6WGH/rM2ixqqtweWO4c0oMJzUozn9Kzw4QBjIeAwtxULFzBekctdqnmfOHzLGpGzKOcgmnzgkbfgLGH3IxFvnC546VZG0mMFltHLGg08DPAkuuLntr7bBOMaRqcrSstfbg6sTiPUMp3rx/JkkzIO8Pjeu5pDPebogYqL4MP/w9jQOk14tKSGnxOtzV1ehTDZbwYmU7SSQF5RVHj3zd8zRoWIXjkNE39N3EO5vGQWXOYQugxdT1++MngGcrY5GIxNSaB4LQemeKPxHJXxzjRcdp9+jumQDZzyzPC5PkhWKy03GoFjTUH/JEwqQfI+SbP3Sn0IwoblgIw7XqgXGh4j41p+CkmqlL7nQ9wwGKfpudk/bog3uKsM9AxIAv1DJPP/MD5mTBoAx0vXfvjx39z3QUNA73PxE8VnmfffW2+pdFkuuoJ3aowgCWZLkm6ldS39Y3owNOrzsop6Z7USqoBu91yDRDVwC0TXFiFNnmm83IEjXXQ9SVgXxlEQWTtui6yIhMymlmEv7uWufE1wr7mgPU7vfXiDadjEuwC5p9TtWZ175c9yXAY1qiESJ3uvhdoy29CQqfUwaDpeIOuh7liSGcDJAaAFbse13TGhMfJoAS1e4afo+2RuFDgAWhgYv5pMWnbFlR2UBcGXvElnY3A4adkXhp35noUnlqpa2sukKMcUY9k4G+4QyUN9ereYaGFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the LTR maximum latency registers through the per-device
saved config store instead of a private pci_cap_saved_state buffer.

Reserve the DWORD by its configuration space offset during device setup,
in pci_reserve_ltr_state(), and keep accessing the registers a DWORD at
a time because some devices only support DWORD access to them.

No functional change intended, other than dropping the per-capability
error messages.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  8 +-------
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 28 +++++++++++++---------------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c8884ce2d2f6..555f6fb9ffb2 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3779,15 +3779,9 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
  */
 void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
-	int error;
-
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
-
-	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
-					    2 * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to allocate suspend buffer for LTR\n");
+	pci_reserve_ltr_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ad0ae5fd0f14..df3ff5ea6e7d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1163,6 +1163,7 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
 void pci_save_ltr_state(struct pci_dev *dev);
+void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ba096fb4d5a6..02185642b1fc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -30,8 +30,6 @@
 void pci_save_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	if (!pci_is_pcie(dev))
 		return;
@@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
 	if (!ltr)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state) {
-		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after resume\n");
+	/* Some broken devices only support dword access to LTR */
+	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
+}
+
+void pci_reserve_ltr_state(struct pci_dev *dev)
+{
+	int ltr;
+
+	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
+	if (!ltr)
 		return;
-	}
 
-	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
+	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
 }
 
 void pci_restore_ltr_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
 	int ltr;
-	u32 *cap;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
+	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
 }
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


