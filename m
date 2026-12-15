Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0984D606A331
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pcdxtLjF
Received: by kanga.kvack.org (Postfix)
	id 392CD6B05B7; Tue, 15 Dec 2026 16:54:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 369996B05B8; Tue, 15 Dec 2026 16:54:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 257F46B05B9; Tue, 15 Dec 2026 16:54:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C4C056B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0601E120830
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
X-FDA: 85547571480.02.563BAE1
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by imf18.hostedemail.com (Postfix) with ESMTP id 2FF681C0018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:18 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pcdxtLjF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3CbchawgKCF49I6PH68GCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--dmatlack.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3CbchawgKCF49I6PH68GCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371658;
	b=UQmIk1pfL21xNNZZu6UkvIb0ArKW5va0StuOKMxxIJ86zGZFCwAQQlHqKe3SpcWD4B9FGJ
	4WLt49bbKFY2kbDPZJ2OcZKmzLcJZ17K8xTOPHn/rdFAjNaGYN6KWOB24aUyEQBo9a45l/
	c7SPYQNufgY7O8A7SouimtvOptnFot8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
	b=R/OJOw5buSuw1mKnX/CAYMB8V2WPEr/hEhVsDIl3Cjh8CraWnWqn4y68ywpjfRbNVqtkYG
	0f5iqItsNxZ7sB3sEZMT0DzIAi8Ff/xQHfDlGaZfI2957GmhY0vLkt5tIYFDW19Wnjn8qm
	AfS+ujinLkp1ZjVnPyX2zdV07Nc8WlM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=pcdxtLjF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3CbchawgKCF49I6PH68GCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--dmatlack.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3CbchawgKCF49I6PH68GCKKCHA.8KIHEJQT-IIGR68G.KNC@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71fbd0db145so135423eaf.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371657; x=1797976457; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
        b=pcdxtLjFCEC2Es9YcQulHr3KXx4opkcHGSpEj+dP9oDZiJEahvPjTLjMJzviRx4ntq
         oRisjTd5GW75JkiNjrbYzij6ZvFRIPNLX9lHSwblhelDYAuESy7rN8a50M0GFe0N6p5v
         eoeL9NQ5Ylr1mw/treUOzvBndjU9w0+R9L0SiUuG7t/kkzlUXfwJPCaXXYTMKxjdXJzJ
         wlVwLSzIZtTA7qa/MyOk/4TmfSXEbfFvDSFkFMDcsEmeOf9HMOky2rNfUO4iggOqKEC+
         Mhv2ikXSqGBTQGdVToJegZz4rO/HE4710ZSANOdkFVvS/ZmYmrRzzeXBjeJeqGhoYxXz
         AlUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371657; x=1797976457;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlNV8SRLowVAlZ6UIFAtHdsHShXow7FC3nbDLcd5oaI=;
        b=1jeNKfbq+3t7ew6Bitr9MEami2WorbIkIDvdCp1NftxS6+31I+/FLrgPdypMUeEC4P
         QzVX+ywGa4GCz3TqUjOEWBcSCGDPV1hJu5bniT63M1Tbbk+uhAxqmjRcAWC9526BCsF7
         3Dc9VUJ5VBqp39Xbt0Opv+f7GRP1pFBbvlaR3YgBMLF0okMT3NgpgzmluTS/T0WiGCmv
         y4KXXsvNo4ng99d6MtTDvd7ZGZogYKNQaWtl6B4DbzZtW8517YCKbX4pqBE2Swj6Myq9
         ytn5tGgnM8bj19RHURZbpoTdyYOB5yf5Yflhp1G9dEpoycUKY7uEl0c3jrZkOyx3a5aO
         m7Bw==
X-Forwarded-Encrypted: i=1; AL+hErH/tC2Jo11kWkMH1eD3HiNeDXUYBKDnXO1GidBQ0J96eWeyjRQ8G77tmQx4kW0Q5uMHXGfvlIaPOA==@kvack.org
X-Gm-Message-State: AB4q+uF+WfD8QXmpMpndyhFBpfAWIeXvA7G944QzIM0ciduExja6/Q2F
	s8UpOEebPw+bMwAr9KE9+cMDQgMclFwgYszSnlG+QowWF2G0BCLLa7fB3AXb38oXugQXHXyXMkb
	8FmYHpQ13EvBTzA==
X-Received: from iohg7-n1.prod.google.com ([2002:a05:6602:a647:10b0:9ea:27fe:e46e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:7087:20b0:71b:1c49:5f21 with SMTP id 006d021491bc7-71f66622d97mr394362eaf.30.1797371657160;
 Tue, 15 Dec 2026 13:54:17 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:53 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-8-dmatlack@google.com>
Subject: [PATCH v3 07/20] PCI: Save PCIe state in the saved config store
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
X-Stat-Signature: yjbd1zf4z7sk74siqtizzbqupsjq8i7e
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2FF681C0018
X-HE-Tag: 1797371658-286129
X-HE-Meta: U2FsdGVkX1+VCr2YsijVGs65unUtm4cG3LY3y1VfKo0RGBLhIR/7BlRw29hmjEpc+t+cQthqWP34+LSVIvQh9LT2R3oBKflxOPJFupv/8SGZQZLMe97tngUxT/BMyTWcp1Tu02akyxWgWC5A6F0OfR6lTkHey65rFOOgOuXBieucLy6mqFV+5sJJhwf0BAM5jEJ0Th3Memfv/gw0iems0m7tXiCFRdUcl5wEobEyy2mXnCh0Mah0lBmKAsxhS7XlIbTg4A/Bw9SLdFGBBOzqthJFxa0Kgp4BA9fv2bDrVJHlRNxhXJbmQk7fHifCzHSYY5FTxHYAkWFkhMs2p8YKu4OLWgMgE25WEi+h2pB0D5pGU9bEpQANtgbSKRier2QSrE6W4QgSoqNGEgHoQnuCMXVRhhNnT0gNwKt1fDoNK9/wyc5f03rgC/a0wl3h2PT+OQvMKZRL7/oETXDx7migwOo4atngL+0Cz3FcRgi+ElP2zPyizE9NXK625WqfqVy2Ldm0vQ/VtlKTQvb3wRDtxbGoGyB1nuuuT0r/CdPWrUwktceBbvc+Rt1QNSs1+yuBT6hoZM//l5p1kU27er6Q4D9OCMZrsccvJ94E02GXJgmAPvYQ5GW6avXL5ogyjeess+sse2iJBBJCNnz75spwdNpFZuvaymUxGGi5AyJ+jCFcT0jUJRa0K5xoY5TMeOmJ5tyjfOsSKzs/zp3f0Dl8gjh5q//y2PBhANB3644VLr454QrDtB8EcsS8bgK+S4ANk3Y4CTgSzTv9jgqHNTYrS2I3mP+Ps65bDSentjCGl+8ROWTYYHiwAXvjZkuUIrOUKSO7DxdPq6x1STYuR9UoiWBIVdO+325hFgiGB9lm04vGDF4m64jfUEAidLy6lC4OOoWO3Tk/UrA/J93VMwx9lqyEnXsMbBOP4769opO+u6ppimb4q133FFwC9O4AyxALKXu1o/ewSmYtoUDs9xd
 0ocvwBpi
 SCFwxmyiQZQMIUvMK1iGw//NCKX+XVT2NG+RVgdIRf6KNH2N18g6y5hDjdVvE99YIMKXscfF8IIUaBH1vur8DfYyNiYmey9JI3PgI/MUsD7ZX7A9J0XsN4CFYffi+2XzHF7gxZjO7aIvm4K7VdARcLU2unNIT6glZtswKkUbP+OvQglbynfXQzvvzF7GClCZioNnQI5BCghynSG+ndvc9TbLbIpGg0Qex/RgEaZwGGud4oliKjd0KRWTh6FiL4K0E+fdrcY9zc+l46x6ilZ/BGYIBeW7G/6cDnq869dGwFBJwBboYmC6nzJwrILL6BMGNGowqnvtpDUCor5Ex1vjqm2lYH5Fj/fofWD1PPS07fAD7faFNCNyhABd+WZ/8OJ8Z9mnmcGQTHfkRdadZ1QKbzEreBhxH7qkWjxar24U01bwkBtJtWUt2CUSgPb/JlnW/ss+gWyzsVQg8HjourpC18b6bjm27JcaVorDz/QeKrULouzfH9n8eu4r+pr/y7xAMsYXdraRaKg+WPOHZ1xKHU/nprfaxEZiyrJR7zwAYC4so2L1nDBif/+qkrQ7J7xu9k5pq4Xw9t0fDEw8fqWsE9OqOz+ovAlt2azwnTOmvW3vRnFh+hpL5l1XrXvrlWKQP+umCAf4tdbdFIdk09pDJ0iWagISnRO8w5pezRyldxtWG8dV+Nf1IBw0JqCn6nF7CoexWble9Yqglvw9zWRxEaJq4BbeFSFj24r2CFOePMD8/lNeTiyqaqFA0EQIdfrW0k3SNwenPJvR20QOncKSjJaGFug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the PCIe capability control registers through the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

Drop the save buffer that quirk_intel_qat_vf_cap() builds by hand. The
quirk handles a device whose PCIe capability is missing from the
capability list: it finds the capability and sets pdev->pcie_cap. The
core allocated the PCIe save buffer only if
pci_find_capability(PCI_CAP_ID_EXP) found the capability, which it never
does on such a device, so the quirk had to build the buffer itself. The
registers are now reserved based on pci_is_pcie() instead, which the
quirk makes true, so the device gets saved state like any other PCIe
device.

The private buffer is an opaque array of u16s whose layout is a contract
between pci_save_pcie_state() and pci_restore_pcie_state(). Anything
else that needs to touch the saved state has to know that contract, e.g.
pci_update_aspm_saved_state() hard-codes that cap[1] is LNKCTL, and
pcie_update_saved_devctl() that DEVCTL comes first. Indexing the saved
state by configuration space offset removes the coupling, so convert
both to pci_saved_config_get_word() and pci_saved_config_set_word().

Describe the registers in pcie_saved_regs[] and drive the reservation
in pci_reserve_pcie_state() and the save and restore loops from it, so
that all three agree on which registers are included.

Keep using pcie_capability_read_word() and pcie_capability_write_word()
to access the hardware. Reserve only the registers the device
implements, which those accessors skipped anyway: the PCIe capability of
a device that implements fewer registers, e.g. a version 1 capability,
may be followed directly by another capability, whose registers must not
be reserved as part of it. Make pcie_capability_reg_implemented()
available to the rest of the PCI core for this. It does not cover
PCI_EXP_SLTCTL2, so that register is still never saved or restored. Save
and restore only the registers that were reserved, which also skips any
whose reservation was refused.

Likewise, skip pci_update_aspm_saved_state() unless the device
implements the Link Control register. This also covers a device without
a PCIe capability, whose pcie_cap of 0 would otherwise point into the
saved header.

Make pci_save_pcie_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCIe save buffer is missing. If the saved config store
could not be allocated, which is reported once during device setup, skip
the PCIe registers when saving, restoring, or updating the saved state.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/access.c    |   2 +-
 drivers/pci/pci.c       | 114 +++++++++++++++++++++++-----------------
 drivers/pci/pci.h       |   1 +
 drivers/pci/pcie/aspm.c |  16 +++---
 drivers/pci/quirks.c    |  30 +----------
 5 files changed, 77 insertions(+), 86 deletions(-)

diff --git a/drivers/pci/access.c b/drivers/pci/access.c
index b123da16b63b..f30fc9a04b9e 100644
--- a/drivers/pci/access.c
+++ b/drivers/pci/access.c
@@ -383,7 +383,7 @@ bool pcie_cap_has_rtctl(const struct pci_dev *dev)
 	       type == PCI_EXP_TYPE_RC_EC;
 }
 
-static bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos)
+bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos)
 {
 	if (!pci_is_pcie(dev))
 		return false;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 83a0e412b173..1b4028de81c1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1816,7 +1816,22 @@ int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state)
 }
 EXPORT_SYMBOL(pci_set_power_state_locked);
 
-#define PCI_EXP_SAVE_REGS	7
+/*
+ * PCIe capability registers saved and restored by the PCI core. Only the
+ * registers a device implements are reserved, since the PCIe capability of a
+ * device that implements fewer of them, e.g. a version 1 capability, may be
+ * followed directly by another capability. Registers that are not reserved
+ * are neither saved nor restored.
+ */
+static const u16 pcie_saved_regs[] = {
+	PCI_EXP_DEVCTL,
+	PCI_EXP_LNKCTL,
+	PCI_EXP_SLTCTL,
+	PCI_EXP_RTCTL,
+	PCI_EXP_DEVCTL2,
+	PCI_EXP_LNKCTL2,
+	PCI_EXP_SLTCTL2,
+};
 
 static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
 						       u16 cap, bool extended)
@@ -1840,41 +1855,49 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
 	return _pci_find_saved_cap(dev, cap, true);
 }
 
-static int pci_save_pcie_state(struct pci_dev *dev)
+static void pci_save_pcie_state(struct pci_dev *dev)
 {
-	int i = 0;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	unsigned int i;
+	u16 val;
 
 	if (!pci_is_pcie(dev))
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+		int pos = dev->pcie_cap + reg;
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
-	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
+		if (!pci_saved_config_reserved(dev, pos))
+			continue;
+
+		pcie_capability_read_word(dev, reg, &val);
+		pci_saved_config_set_word(dev, pos, val);
+	}
 
 	pci_save_aspm_l1ss_state(dev);
 	pci_save_ltr_state(dev);
+}
 
-	return 0;
+static void pci_reserve_pcie_state(struct pci_dev *dev)
+{
+	unsigned int i;
+
+	if (!pci_is_pcie(dev))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+
+		if (!pcie_capability_reg_implemented(dev, reg))
+			continue;
+
+		pci_saved_config_reserve(dev, dev->pcie_cap + reg, sizeof(u16));
+	}
 }
 
 static void pci_restore_pcie_state(struct pci_dev *dev)
 {
-	int i = 0;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	unsigned int i;
 
 	/*
 	 * Restore max latencies (in the LTR capability) before enabling
@@ -1883,8 +1906,7 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	pci_restore_ltr_state(dev);
 	pci_restore_aspm_l1ss_state(dev);
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pci_is_pcie(dev) || !pci_saved_config_available(dev))
 		return;
 
 	/*
@@ -1894,32 +1916,33 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	 */
 	pci_bridge_reconfigure_ltr(dev);
 
-	cap = (u16 *)&save_state->cap.data[0];
-	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
-	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
+	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
+		u16 reg = pcie_saved_regs[i];
+		int pos = dev->pcie_cap + reg;
+		u16 val;
+
+		if (!pci_saved_config_reserved(dev, pos))
+			continue;
+
+		val = pci_saved_config_get_word(dev, pos);
+		pcie_capability_write_word(dev, reg, val);
+	}
 }
 
 /*
  * Update the saved copy of the Device Control register after changing it, so
- * that pci_restore_state() doesn't put back a stale value.  Device Control is
- * the first register saved by pci_save_pcie_state().
+ * that pci_restore_state() doesn't put back a stale value.
  */
 static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *devctl;
+	int pos = dev->pcie_cap + PCI_EXP_DEVCTL;
+	u16 devctl;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pci_is_pcie(dev) || !pci_saved_config_available(dev))
 		return;
 
-	devctl = (u16 *)&save_state->cap.data[0];
-	*devctl = (*devctl & ~clear) | set;
+	devctl = pci_saved_config_get_word(dev, pos);
+	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
 static int pci_save_pcix_state(struct pci_dev *dev)
@@ -1974,9 +1997,7 @@ int pci_save_state(struct pci_dev *dev)
 	}
 	dev->state_saved = true;
 
-	i = pci_save_pcie_state(dev);
-	if (i != 0)
-		return i;
+	pci_save_pcie_state(dev);
 
 	i = pci_save_pcix_state(dev);
 	if (i != 0)
@@ -3767,10 +3788,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
 	int error;
 
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_EXP,
-					PCI_EXP_SAVE_REGS * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI Express save buffer\n");
+	pci_reserve_pcie_state(dev);
 
 	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
 	if (error)
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 000ac60b8dfe..ad0ae5fd0f14 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -128,6 +128,7 @@ extern struct mutex pci_rescan_remove_lock;
 bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
 bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
+bool pcie_capability_reg_implemented(struct pci_dev *dev, int pos);
 
 /* Standard Capability finder */
 /**
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..ba096fb4d5a6 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -324,26 +324,24 @@ static int policy_to_clkpm_state(struct pcie_link_state *link)
 
 static void pci_update_aspm_saved_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
-	u16 *cap, lnkctl, aspm_ctl;
+	u16 lnkctl, aspm_ctl;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
-	if (!save_state)
+	if (!pcie_capability_reg_implemented(dev, PCI_EXP_LNKCTL) ||
+	    !pci_saved_config_available(dev))
 		return;
 
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &lnkctl);
 
 	/*
-	 * Update ASPM and CLKREQ bits of LNKCTL in save_state. We only
+	 * Update ASPM and CLKREQ bits of LNKCTL in the saved state. We only
 	 * write PCI_EXP_LNKCTL_CCC during enumeration, so it shouldn't
-	 * change after being captured in save_state.
+	 * change after being captured in the saved state.
 	 */
 	aspm_ctl = lnkctl & (PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
 	lnkctl &= ~(PCI_EXP_LNKCTL_ASPMC | PCI_EXP_LNKCTL_CLKREQ_EN);
 
-	/* Depends on pci_save_pcie_state(): cap[1] is LNKCTL */
-	cap = (u16 *)&save_state->cap.data[0];
-	cap[1] = lnkctl | aspm_ctl;
+	pci_saved_config_set_word(dev, dev->pcie_cap + PCI_EXP_LNKCTL,
+				  lnkctl | aspm_ctl);
 }
 
 static void pcie_set_clkpm_nocheck(struct pcie_link_state *link, int enable)
diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index fb3c5d517f91..191b722ab612 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -5665,10 +5665,9 @@ int pci_dev_specific_disable_acs_redir(struct pci_dev *dev)
  */
 static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 {
-	int pos, i = 0, ret;
+	int pos, ret;
 	u8 next_cap;
-	u16 reg16, *cap;
-	struct pci_cap_saved_state *state;
+	u16 reg16;
 
 	/* Bail if the hardware bug is fixed */
 	if (pdev->pcie_cap || pci_find_capability(pdev, PCI_CAP_ID_EXP))
@@ -5699,10 +5698,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 	pci_read_config_word(pdev, pos, &reg16);
 	if (reg16 == (0x0000 | PCI_CAP_ID_EXP)) {
 		u32 status;
-#ifndef PCI_EXP_SAVE_REGS
-#define PCI_EXP_SAVE_REGS     7
-#endif
-		int size = PCI_EXP_SAVE_REGS * sizeof(u16);
 
 		pdev->pcie_cap = pos;
 		pci_read_config_word(pdev, pos + PCI_EXP_FLAGS, &reg16);
@@ -5714,27 +5709,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
 		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
 		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
 			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
-
-		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
-			return;
-
-		/* Save PCIe cap */
-		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
-		if (!state)
-			return;
-
-		state->cap.cap_nr = PCI_CAP_ID_EXP;
-		state->cap.cap_extended = 0;
-		state->cap.size = size;
-		cap = (u16 *)&state->cap.data[0];
-		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
-		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
-		hlist_add_head(&state->next, &pdev->saved_cap_space);
 	}
 }
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x443, quirk_intel_qat_vf_cap);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


