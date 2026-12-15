Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9B88606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CswC1gQG
Received: by kanga.kvack.org (Postfix)
	id 42D8C6B05BC; Tue, 15 Dec 2026 16:54:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DE276B05BE; Tue, 15 Dec 2026 16:54:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A7396B05BF; Tue, 15 Dec 2026 16:54:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB9E06B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 06D50160633
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:19 +0000 (UTC)
X-FDA: 85547571438.04.6B58164
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf07.hostedemail.com (Postfix) with ESMTP id 18EDC40011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CswC1gQG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 3B7chawgKCFw7G4NF46EAIIAF8.6IGFCHOR-GGEP46E.ILA@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3B7chawgKCFw7G4NF46EAIIAF8.6IGFCHOR-GGEP46E.ILA@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371657;
	b=oxk5mKiQoAOl9oZFomMSJxPisjkOi9k/NP8XN9AFES0H7r7QWIlnqwwF1/YJmYG5bRa4KT
	Go9qYooLNMeXB99ylrVTTMNKs/6n1J5hJkfsQT39wjHGZkN61uW5pxtWLVakY9ceJh/Fdw
	3EkKJqRnmk5kHq0c3e/ooRC4C6dhtBU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371657;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
	b=O3Tup5jPirpJHuKgsVkFXfHll6YhnbwBNKEI6xAnZa1LFGmLdmTS8RBFGR68xetkBipeCg
	lbd4T18KGZ+J/ev2cGMwtDO1kT/Jg16MySltQZzNT2mkMlMggH/nnSq9Mof9GbMkvMHUap
	prYL2eD8L0t+dCOoCqBO6F2IMoBLzCk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CswC1gQG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 3B7chawgKCFw7G4NF46EAIIAF8.6IGFCHOR-GGEP46E.ILA@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3B7chawgKCFw7G4NF46EAIIAF8.6IGFCHOR-GGEP46E.ILA@flex--dmatlack.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862b952fb06so888820a34.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371656; x=1797976456; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=CswC1gQGAwlfR4AXnOuK/MAEU828xwDfz5Bi4e+MVegRNa/khOMt4VhXBx1Ra4kdV+
         WZ+xS/G6EXOY2T8nFud/+tzg4t4Bc6nJwnBAI09c+mWEZUrhfiRlIAs275nnfd1lIQax
         a4pw6WLu3Lg7NqYE3PjGFLK+eDEacuxWLS7SoQnqCLnjbOHlYqYqkzZF/2bZTijtItaA
         9InazzGH4Pba/X/KJOf3lYDI36tc0+sF90yXlW7i6McS4RdHXRd2BnxoYj7/490YZNiC
         Tdb3I0a/yA1NKvIZaX22WNteULtJRsd5is9haZASfUsG2t0eks/dZ1q4ZXd4wZmlGzPj
         GBgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371656; x=1797976456;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=jvgePcMthO5+ROUfXI8AsU4HJheffvsUmrZNu/NZN6i0jDTaDYkBlGyz0BqBOXaxym
         eA88Ech6L+oEIAryGnXqe7WvO8KSBlEocxfpwubqyDWTBa7skwOS/nctAgsmk9SDBI9i
         xkQlvJNJlDYzdHWFqVdwBtg3p2UOMiWZZy5pKYlZjysZvwqlfuR5DPAxgAfX6onJnFDf
         0yTwVDFzKpBSRotWecUbghZI7hNNjhV7erw/PZx4cOxRhW/Dnkv1pn99SjulmZUSOGPS
         WgtWm7iGsq1ixb8HgxLPhvroS5GwO0Jk0dsBl+T58fOADQJkRC5nrfb+CZlJAVl4WrDe
         9qHQ==
X-Forwarded-Encrypted: i=1; AL+hErH7DL+JZCGeOqheaVhk8Fx+/bb0g4BGE/BRsHqJLgcqglFBRNpr8b/LQ+N6eu3ni9/aLNduerocsA==@kvack.org
X-Gm-Message-State: AB4q+uHZyNk8zdp9vq4iTfn0c8gpx0XWhLwUYT+8GWt+PFemekQGO8md
	tUmVT9AXoKGrMV7oqlifGRP++1CoyQXqvCmraIsjrNWBex2pjxbf2xS6SbSnaAUKQYOobv/vk39
	dOkI13K4aq2e/6A==
X-Received: from ilb12-n2.prod.google.com ([2002:a05:6e02:530c:20b0:520:6d86:da98])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1990:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-71ff43dc8d4mr85166eaf.48.1797371655990;
 Tue, 15 Dec 2026 13:54:15 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:52 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-7-dmatlack@google.com>
Subject: [PATCH v3 06/20] PCI: Lay out struct pci_saved_state by configuration
 space offset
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
X-Stat-Signature: sctm9wt4d93u1ws9f5r19etiipfc1bht
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 18EDC40011
X-HE-Tag: 1797371656-84432
X-HE-Meta: U2FsdGVkX1+/FJKhKnHzH7BFvOnBM6NI9zEeZa2MZMvd+N7AxGFzWtxpbqauXryXrCIubSt22vVPmZyXcd/yAw9mBvEm9w+mDhFdlGbRJSy5gj6Iaf0aj/NZQRQ1z7/loDlYkcU2932CyxCbR2a2T+e1tjFasCCl75LB+JDGYFzJQF2jhzDAATYAmxOTpWK94+SWTlrWTx8PU7jqpYruSPS7ytvVJAHi1wnAtjxnMzp613rH4Ujal6JiIr731liEAcHYdTRcg5IEUEsYs99EVKk4DLmuNG9lOMjONOFjT6beP5QBSbEChGDmOp5nvphV3zul4LryGp1pJVGd4CIUuJX7oNtOw2vFxBj5/d7ECluCNc/QkzY86eF26AyiT3Z/HSXCVjjb9wqaW0BBSvWD7Ozy2aPzPVFfa0P90nFZ0LKPOPHHKE48KZCatBSZXys6m/9zh0KAhYbNqLkiOsAMlN9JueT4VPnplKkmcGL58NTp/clD0h9Q86RfZjDzvngYw71MzFyCIvfCfBVuUgpDbbYq+kOjco2rnRmgiWs9C8s0zSaucPabtf6M8rahBe2SOsOJDS3m1Gi4Ew19SkYNVzv7Q59451dgUYtPP2xw+U484sPY8e7zKkHdQ/159PJ72iDbrah22oDc6wsuMhQBVlJPY3qArdbohkYncmR0ckwPDL7zCPxzujdOyp5R2xm0eb7EzH2mmSjc9DPwXtYLTA5lzUDJjQbOmaq8hs+6cLJRNa9xfqM253ueCQqACCCaJZ+DTJTBs6BRxgwo/gD7YE2tLHye3ZTExcrod91Bk8KDKU8c8Oex+aEIMJjj/SlNlOflqv6VfDsnuZCeoDMB/0gsVl5+hTjVI4iUaDe9DeiUJHtvyCb2z6Y4Vn8mYWJQW/BdhKQqN7mofW9n8jEnVp5MFU/OHC5pCkX7GEMxo+CwgFj7h5vIWBNOLFEWlCDU0js8naCj0mQYFnyK45+
 GHveDhmC
 iphJqfwOSukNgrvSKYB7KUxhh8Sviqb6sC+94cvnTPYLLErzzu9krQNJ7Nd8R5g9Y680OWWTs4o+Ae8sWnLlM0pOvppDJ2BFubhUu+Sqvu5WDx974rW5WiBoVEK9TEK2TUFJ9SGC23zD6pxNuJjPU5QyQjiag2uTqbJSmgeHXfHrVgzXsJa2DTghzec9yktHdalZ1hoNtgYG8ZchyAz5K7ERaY0lieTqYsKFA8M+62lUnO4IRYyfxg2eIr1nZ6WEsFfaoIs3hvBn4iJM2A/wE1Kv3b8y+Zb8osQbN94X4U+7VOZInijunUWynObwQn0oLjs9CSM6LndngchL+MDu8/FHFQJQfwODd0hcJVXRO8WIe9fTgviVO07+Ug8frStfC6i4OMn6qgI8iD+2hX9U8H1CtVj4DJldp75eYvEgdHcOcQ12q6FtSBSa/s3XCradU49sYiCro9xGgsFhVwhUybTF6kLGCO2I9hfcBNnSlnVsdXAU87M8ULD1UhG/fZtztoXbuKfuDhsJqSJufpQzM+kTGq89A26HZs+da4WVyif+rTmNC0r0SPso5CRAfeiWYMsYjcFRVS2rOigpSXPp/IwuFJYA6DLqfp0g5RU1F0b5tvY68jaLQ2M0JQKYK+kTto0PPcEDAp3pDJXRY8SFPgKpSb1iEdDhApG0Fw3KNorX2aXb9Hsbj37Ei0o4d4VOKMjcYQx2oHMLYXLErXhAkbLGNU4R3rVpxNCodiZKEVXZos48SKdWPRXY1ezWWvYpI4dezaAnh+scvNe1IaiC9Ky9KwazjVzNz/0VYEPVpeJ3J84dlLnEHaEAaFT+f6fCKjJqgSYwNBbHVmyw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Store a device's saved state as a bitmap of the configuration space DWORDs
that were saved plus their values, instead of a copy of the configuration
space header followed by a list of pci_cap_saved_data records.

The old layout is defined by the kernel that saved the state, which ties
the blob to that kernel, so VFIO cannot carry a device's saved state
across a Live Update. In the new layout, a value's position follows from
the offset of its register in the device's configuration space.

The saved config store already describes the header and every reserved
register the same way, so pci_store_saved_state() copies whatever
pci_saved_config_reserved() reports as saved, and pci_load_saved_state()
writes each value back with pci_saved_config_set_dword(). In
pci_load_saved_state(), keep refusing state that the device has nowhere
to put, the equivalent of the old check that the capability existed and
its record was the expected size, since state saved from a different
device or kernel may name an offset that this device did not reserve.

No capability uses the store yet, and the patches that follow move them
into it one at a time, so keep appending the records of the capabilities
that still have their own buffer after the saved DWORDs. The blob
therefore continues to describe all of a device's saved state at every
step; a later patch drops the records once there are none left.

The bitmap adds 128 bytes to the blob. For example, once every
capability has moved into the store, the blob for an endpoint with PCIe,
AER, LTR and L1SS state grows from 146 to 236 bytes.

struct pci_saved_state is opaque to everything outside drivers/pci, so no
caller needs to change.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 76 ++++++++++++++++++++++++++++++++++++++++-------
 drivers/pci/pci.h |  3 ++
 2 files changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 2b685df92a89..83a0e412b173 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2071,11 +2071,37 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ *
+ * Capabilities that have not moved to the saved config store yet keep their
+ * own buffer, and their records trail @dword_val until the last of those
+ * buffers goes away. Both areas vary in length and only one of them can be a
+ * flexible array member, so the records are reached with
+ * pci_saved_state_records() rather than declared here.
+ */
 struct pci_saved_state {
-	u32 config_space[16];
-	struct pci_cap_saved_data cap[];
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
+/*
+ * The records that follow the saved DWORDs, one per capability that still has
+ * its own save buffer, terminated by an empty record.
+ */
+static struct pci_cap_saved_data *
+pci_saved_state_records(struct pci_saved_state *state)
+{
+	unsigned int nr_dwords = bitmap_weight(state->dword_map,
+					       PCI_CFG_SPACE_EXP_DWORDS);
+
+	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
+}
+
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2085,16 +2111,27 @@ struct pci_saved_state {
  */
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
-	struct pci_saved_state *state;
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
+	struct pci_saved_state *state;
+	unsigned int dword, i = 0;
 	size_t size;
 
 	if (!dev->state_saved)
 		return NULL;
 
-	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
+	bitmap_zero(map, PCI_CFG_SPACE_EXP_DWORDS);
+	for (dword = 0; dword < PCI_CFG_SPACE_EXP_DWORDS; dword++) {
+		if (pci_saved_config_reserved(dev, dword * sizeof(u32)))
+			__set_bit(dword, map);
+	}
 
+	size = struct_size(state, dword_val,
+			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
+
+	/* Room for the buffers that are left, and for the terminator */
+	size += sizeof(struct pci_cap_saved_data);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
 
@@ -2102,16 +2139,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config.header,
-	       sizeof(state->config_space));
+	bitmap_copy(state->dword_map, map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
-	/* Empty cap_save terminates list */
+	/* Empty record terminates the list */
 
 	return state;
 }
@@ -2126,16 +2169,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
 
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config.header, state->config_space,
-	       sizeof(state->config_space));
+	for_each_set_bit(dword, state->dword_map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		/*
+		 * Refuse state that the device has nowhere to put, e.g.
+		 * because it was saved from a different device.
+		 */
+		if (!pci_saved_config_reserved(dev, off))
+			return -EINVAL;
+
+		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index b59464296827..000ac60b8dfe 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,9 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
 
+/* DWORDs of the largest configuration space a device can have */
+#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


