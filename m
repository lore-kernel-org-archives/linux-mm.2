Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9282606A6AD
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WSKXp6JU
Received: by kanga.kvack.org (Postfix)
	id 3B8996B05B3; Tue, 15 Dec 2026 16:54:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 395836B05B5; Tue, 15 Dec 2026 16:54:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A5C36B05B6; Tue, 15 Dec 2026 16:54:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DD28B6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6D72CA8462
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:14 +0000 (UTC)
X-FDA: 85547571228.23.717F9FE
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9CE14180006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:12 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WSKXp6JU;
	spf=pass (imf16.hostedemail.com: domain of 3A7chawgKCFg3C0JB02A6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--dmatlack.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3A7chawgKCFg3C0JB02A6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371652;
	b=jYPvReCOHer8uPGvZNP8tV2y9w0WP51bGtYMZP7gOI5OnQO7d6K740OTCcSvjyz5uB9hfo
	itMIX5W+uOPNabMSk6ryhKCqvjD6GNjX4JKQXO4NQIEZjvOonxBXxVNg+3Tgr4Y+TtVpS3
	3wQra8rP2FT4wzh/vYwreeIiUV38kwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
	b=RlBYEnHFguZIDqr4vffdItN/RzdodKtzCeV+TTSzjpDhSHmEegqgRylm73oViBEhZUHWd2
	hzzcCuKuwbvJ1Zz32739rU9Y2F1CoWCH/DzwAYLVuuoZ11mUVlxmremlnVW10wLRrOLSy3
	3LP6w2srawRNOjBcqGFqm9lAvEHNbYU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WSKXp6JU;
	spf=pass (imf16.hostedemail.com: domain of 3A7chawgKCFg3C0JB02A6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--dmatlack.bounces.google.com designates 209.85.161.69 as permitted sender) smtp.mailfrom=3A7chawgKCFg3C0JB02A6EE6B4.2ECB8DKN-CCAL02A.EH6@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71f0c240b0fso205071eaf.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371652; x=1797976452; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
        b=WSKXp6JUVLM5iih+BrOz1rPFoEIxlrt1iq1ZpFiZTtyi+U99heUWhZDguh3QXaezmG
         /51Gc4NBvc8GWNaSLEqAhM071HdhfNFj0BwdCtcL17/NJaP3zHOSX+PLnfuXMHFyhxDp
         RXkNnXPYDAWF9MhVVGalJPMJgKng//A/XrTee7jx3ux8fIfShzq6DLmEJgRKgRjY5Nol
         j2IW+0QDSOHzZ5pozNBmzY4X3gLF4wwHAxNGMODTkcHdSLlL4atZ2CCVb24EcH6cjOMw
         VWP9Xa60Mw9gVHILI3lDMLVYRtkcIsbB2JXISWLO7kNPyCNUZtbL6YBO9P2Agc2IL52V
         4ORw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371652; x=1797976452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
        b=YLCTcwEcsgvOcjgAuWGS3qpFEeA7rnoqVeYs5ES2YPDfKosp+vhaCXbYcIaVGV7QfN
         dzGJnbEzAtIuQXy3P6ulpgnnPyRSl5P9anI3fpj8DC3FbenBAseuJXL1sJFto4OxJ7Ym
         ZvpgJkoJvke2SGMmjW7aaI6lw+LifUct3DPSO5tqxiOLrtqNbNJl8AI4mKKN9xaEOXG0
         Z4b91z9U2AZ1NnV8zhusMTSMotjFHn20QNMyi0ZvWevyRGMZY6Waby2MhR8+pAnmx6OR
         wc3LWo8YLP2wi3Kbc1MBZMiV/1fBa2FUNKiOMFODS4xTspWT2cs9KWAYnMP8ES0uebe9
         lzKg==
X-Forwarded-Encrypted: i=1; AL+hErHFV4BpAqiQp3zieJRDaZUlglS1bytPSZEEDRsdLGkN2z33MRAyRhqSzKXvpxLBPDOjU5olyLyz9Q==@kvack.org
X-Gm-Message-State: AB4q+uGbfBWVgTImJj4H3uTFIk8Ss+4qSV8mq88SDze42ZMhChmM+uFD
	osi+rHz8I5GwROyK9b9orYOXumtb/VuNpNQclqGhNjLoDRLAImmAebEv8phCbWN0iejyKAYIOn7
	yHc6YYh3cl5Du7w==
X-Received: from ilnv4.prod.google.com ([2002:a92:c804:0:b0:53c:f2dd:1e17])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d8:20b0:71b:bfdb:69c5 with SMTP id 006d021491bc7-71f69c4bae6mr363579eaf.53.1797371651528;
 Tue, 15 Dec 2026 13:54:11 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:48 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-3-dmatlack@google.com>
Subject: [PATCH v3 02/20] PCI: Add accessors for the saved configuration space header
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
X-Rspam-User:
X-Rspamd-Queue-Id: 9CE14180006
X-Rspamd-Server: rspam03
X-Stat-Signature: pz9i349cik6womyr16trsc5zkgi8xwaz
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371652-520379
X-HE-Meta: U2FsdGVkX1/vF3WiPtxxAI1BSZx88TfxI7kmAa1zEkOZK3LTJhIrTD0l/oOEBogV366x4qT7tSA/i90NbSoom5/C8xcLRP6YLEhtbNi0tCYu4AyT2ReKNFLfFLvkP8csrOz4hv+Y8anK/+3zCOOZFtFKzwFDLSW+NxIL8Bv08kn+JnSBKjfZGPQ8giH6Ll68P8aWHsOj5IcwXwT7hQno9OzaOGkgj/yCM9N8NvRuYDN300Jah9Gb0kJtg/RrwQiKkK9w/NCvdXdSIFE5drMwQ9a882Bi0S6ivgwvslHQKNGJSoAgydaWMDsc56Tq2X0In+x59QbnLi+hyEuhRuMSb5NXzU8jJuOY6j8luahTrXjl4Vm2OC+5OXpSDQRKQnhAD4qG+X0RkkkKZuAp57rmjhRD0rq6GDf9uS57y3EOhBl2U/p4C5vLOjN/LIIjkWHmfoOcRbgNM+WlBVUv+xx1JJYiv4noqc7L1dBKPr6LpOz0Jzktc6/kMgqEzvz/iekx804qXvmawH74PWGRQDlp0IL69j+ZS6OZpFdSUNo9eYvmg5QY68qDNTJuyx9rwUbvIKQWVZUIc3TXLlGUkOg0Cy1PDM1HvgVpBrkXuHb9Zu6N1SjSOXNdpKIkokXj255yPv2GsePOP42M2DSQ0qdOZX9oboEYgJOihjtvAfm7GJwvSnDBOIcnmBCDhPbalGPpJaDJtfnXgmKOfIqsrVHGk0EJoamPrVEEYW7ghUwHMXRnZWL6k0VoJiN0EfNIWMLuTVVC5ciPcwF0lziHsQqGsVFZUo/2n2yd+aL/EBAzlq+vtweSK4GAMRuwqYK/ihLjzEBEYLKvcwLFlt1RLGAHg+pPCKdEBNcufPU5yDU8JU1UhGI8FizneBiqQ+jmVnXoNtcClpRfYB2JvVtekumsrISmrZzFejjgRp+d7e03zVcsa13+EHEkjr4Glvwit77ZPki9Yzhe0OA8dUUpDrY
 B68Eyr98
 gCVZAm+gLj1Dsz9DFcE81YHry4q6l6Jdpg7UbqV1VO192vFkF+uTapXGVPhp01aieFuFT7bjk8WlvNjNrG9dyZo4lSMBF2JLqeggUTb2BOcKV5ecXqBy5WwG44xnfYLBhQAMWGP9gUzT2psoOxJlc7GNRg8cLh0KPWZGg/XxnRCbSbuRItrDftShi+va4zu4eETZIjjIVJ7A3D0WGzOEL1bu8SQIVXGDbPr9Gu65y3pfPotUFaLnUqiTzX3yRCShoDz5m7pNEVLEbjQ7vIq+Xb60uXjzDIepKIhlxY+vFgTMa64hQwkq3NgXhJF1oGNDj7Nzg5LWMu0lW51E/SU2tgHkgNOo4Rzc8/hfV6LhBpMbXlKgBAgicZmcM+/E5KczrfeYqVNdRgX2WdtOuUswqJF7eYi6gu3SY0sUKT7bzxoJwjU3j/ibpVClHv92Y8hXyscefnyXP0Nv4EQsi4aSxnuOiVhd9ZdUM63vmlCqv2geo2Qqy/s69Uc20MN+tIB3QQUKuAWABecNqWU2pGZDRmxQlt2INtpJ3G735VQJ+enVLkK0ifYBH4Sr+8z6GBr3Gq+YjpE0/Rp5/ndSfO25aqoqlMngphljW/nZLmo8TE86RKT2f2MDotN9YA3wgkk53aHHmUV8MHS6sVdw+3wLDYWnKniXyYY60tpBkAYqp4eyLFRG5e70i63Aeuzo2r6wISkYIrTWtJB6W2arQjEYTLE7eZxctKiC72xylthuo52YfyJVAJm4vgPY1xAO7C/AD+uHGMlVdzwWeycUuHzQe1oamtQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
and change the configuration space header that pci_save_state() saved,
and use pci_saved_config_set_dword() in pci_std_update_resource() instead
of writing pci_dev.saved_config_space[] directly.

The PCI core is about to change how it stores a device's saved
configuration space, so code outside the PCI core must stop accessing
saved_config_space[] directly. Export pci_saved_config_get_dword() for
amdgpu, which writes the saved header back by hand after a reset.
pci_saved_config_set_dword() is only needed inside the PCI core.

For now, both accept only DWORD-aligned offsets within the header and
are backed by saved_config_space[].

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/Makefile       |  3 +-
 drivers/pci/pci.h          |  2 ++
 drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
 drivers/pci/setup-res.c    |  4 +--
 include/linux/pci.h        |  1 +
 5 files changed, 63 insertions(+), 3 deletions(-)
 create mode 100644 drivers/pci/saved-config.c

diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index e8d003cb6757..55a32db2566f 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -5,7 +5,8 @@
 obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
 				   remove.o pci.o pci-driver.o search.o \
 				   rebar.o rom.o setup-res.o irq.o vpd.o \
-				   setup-bus.o vc.o mmap.o devres.o
+				   setup-bus.o vc.o mmap.o devres.o \
+				   saved-config.o
 
 obj-$(CONFIG_PCI)		+= msi/
 obj-$(CONFIG_PCI)		+= pcie/
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 8fc4b18738bf..f703a00a3e41 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
+
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
 #define PCI_PM_D3HOT_WAIT       10	/* msec */
 #define PCI_PM_D3COLD_WAIT      100	/* msec */
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
new file mode 100644
index 000000000000..8c0addc496c4
--- /dev/null
+++ b/drivers/pci/saved-config.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Saved configuration space.
+ *
+ * pci_save_state() saves a device's configuration space header, and
+ * pci_restore_state() writes it back. Code that needs to read or change the
+ * saved values in between uses the accessors below, so that it does not
+ * depend on how the PCI core stores them.
+ */
+
+#include <linux/pci.h>
+
+#include "pci.h"
+
+static bool pci_saved_config_valid_off(unsigned int off)
+{
+	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
+			     !IS_ALIGNED(off, sizeof(u32)));
+}
+
+/**
+ * pci_saved_config_get_dword - get the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Only the configuration space header can be read with this, i.e. @off must
+ * be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ *
+ * Return: the value of the register saved by pci_save_state(), or 0 if @off
+ * is not valid.
+ */
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
+{
+	if (!pci_saved_config_valid_off(off))
+		return 0;
+
+	return dev->saved_config_space[off / sizeof(u32)];
+}
+EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
+
+/**
+ * pci_saved_config_set_dword - change the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @val: value to save
+ *
+ * Only the configuration space header can be changed with this, i.e. @off
+ * must be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ */
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
+{
+	if (!pci_saved_config_valid_off(off))
+		return;
+
+	dev->saved_config_space[off / sizeof(u32)] = val;
+}
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..539d276c1248 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -102,7 +102,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	}
 
 	pci_write_config_dword(dev, reg, new);
-	dev->saved_config_space[reg / 4] = new;
+	pci_saved_config_set_dword(dev, reg, new);
 	pci_read_config_dword(dev, reg, &check);
 
 	if ((new ^ check) & mask) {
@@ -113,7 +113,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	if (res->flags & IORESOURCE_MEM_64) {
 		new = region.start >> 16 >> 16;
 		pci_write_config_dword(dev, reg + 4, new);
-		dev->saved_config_space[(reg + 4) / 4] = new;
+		pci_saved_config_set_dword(dev, reg + 4, new);
 		pci_read_config_dword(dev, reg + 4, &check);
 		if (check != new) {
 			pci_err(dev, "%s: error updating (high %#010x != %#010x)\n",
diff --git a/include/linux/pci.h b/include/linux/pci.h
index c77bfcc1d759..a8075a246b18 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1541,6 +1541,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state);
 int pci_load_and_free_saved_state(struct pci_dev *dev,
 				  struct pci_saved_state **state);
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off);
 int pci_platform_power_transition(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


