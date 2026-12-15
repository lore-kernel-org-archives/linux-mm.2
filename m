Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB8FC606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P3r63Vov
Received: by kanga.kvack.org (Postfix)
	id A96D06B05C6; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6E9B6B05C7; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 984B76B05C8; Tue, 15 Dec 2026 16:54:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 113416B05C6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:33 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4CC19A841C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:33 +0000 (UTC)
X-FDA: 85547572026.07.EC77F44
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8D7FF12000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P3r63Vov;
	spf=pass (imf29.hostedemail.com: domain of 3FrchawgKCGsMVJcUJLTPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3FrchawgKCGsMVJcUJLTPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371671;
	b=tqZz+T6VTBqIRDP4CiQKcY8UqI1+0JJTN0XZ45PppRoQjG0Mf+xJtqGH2FIOT8Uuitn/j+
	/0nn1BcpUKdt973tMgBvcTy50D+FHv+P8MBjC84QCKbJVHgsJfn8XqzsJzSO6mMnBhGyBR
	TiQRONajQfbcjiy8dYsQF+W6e0XugZo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
	b=nh+OINaG1JQAPbm/cQvojlVtlnHRsltdeLD1+0xCoonu65hjEc1V8IHg8ZFv4zHPdEVC8a
	zQTOt1OLLLc4ImI+aZbF8hfCdNvn0M7qfV9xm83bqWFM3jpKhGVlF+QoVFItCATEmgREdN
	73G8QKCBs4QjQEdoJc5Du08DMQ38mp0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P3r63Vov;
	spf=pass (imf29.hostedemail.com: domain of 3FrchawgKCGsMVJcUJLTPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3FrchawgKCGsMVJcUJLTPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71f9ad7a095so154691eaf.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371671; x=1797976471; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=P3r63VovBOGqojI3HDWl0AQ2a4mmv8CqmleE3EGKLy6TdcBOWkj62k7aQs9UQJXjdU
         2C2/ij9N2LCljLOmHrEbz/jQ9sVTwy0IPkI2xLlOxkvweMXM+ckrMCL2f5QCE+reb0pE
         8d9uPYrwzlYjDfc2hKfS+gF42p82q7bvUCm9dHpIbO+QcboG4JIM6IMzyXyF5mNF01Rv
         znkCyRE9JVgHxNIZWkR2jv5GRnPh56v8mtgYevSH5EGC+W02ktszgJyeEkUgfgPlUr+0
         lTvIGFa+6pljC317CznFBW+dtEe1IP9vvAQsHedmqi8mf8vyBHBZ/l1HaZXqSoLXY/7V
         WZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371671; x=1797976471;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jat+yunzsIvOiVIHWO3uFbMy/qWOKzQOj6g8cJbBNIY=;
        b=qiqxUHQC0l+ts4tIjOiO+Cfk4ZyQv5dLc/k6B1BDyins49fUUjvXFzN8MrTOQ3E2Pk
         s3E54Kyi41QsbWNv+kGCU1eYHJs+q2qNH0+grr+ih6HmtZANb2CGXOMH9F8MV5uVvymg
         N5RbWjAGWfrfYOpYe17o6CaoFGmUa6Z7DKuOvAlBWJGw761p2XuBiViY/eddM+BPJfou
         O+iBAKEpByasNAjdKQRrKhPY1rbhoVb8/nSOQQMqKL6/Lmeeezwn3lPny60kbKvld4r1
         3iHrwotSm6VQlaOtxvHUMK6anySQZVvLlY7csvXzOW/wjpP0Ypr0PT2ADA1iuDl2csyp
         vF+A==
X-Forwarded-Encrypted: i=1; AL+hErH9PzBX22SGz8WjfevpH2atKRHe3VJS9aeZOOtpTV04m5vPn9soqxY2W3RFcyevpJz7fjJ8AlO0sg==@kvack.org
X-Gm-Message-State: AB4q+uE27uBarCq6U+4aH5RKl/lA8W6ihsk2qSyXaGJtjXK3TxaXhQyz
	FNkTgLYsJfoxUQcQLLR6vhBmSgkAkZ9xuiFk9SzztYnbFVK4NPcZtLPLJf8OUCYmiTnRR8nqvmd
	j6qiXJgcLNQ1Afw==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3386:20b0:71b:817f:63cd with SMTP id 006d021491bc7-71ff1f2dde1mr63854eaf.56.1797371670467;
 Tue, 15 Dec 2026 13:54:30 -0800 (PST)
Date: Tue, 15 Dec 2026 21:54:05 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-20-dmatlack@google.com>
Subject: [PATCH v3 19/20] PCI: Remove the per-capability save buffers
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
X-Stat-Signature: n8yz896u1impyohaj1xj58pxcikbyfth
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8D7FF12000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797371671-564104
X-HE-Meta: U2FsdGVkX188Dsb99GjJp76ZmUgX7/vJbLRI5iH2/iLWGdhGggKWIK2V/bzzVSqlwVciB6n+4+7lrS09PV3csYWw7Dm7U34b3m6MET9bq5fSs+xETPmi7LcqAopYx6Z3kZKm/dRZQyblL4voHTw1Ag+VHnzhoiJKTOWWuwF+WPTEzxpHeJhqc9I8yD+t1DHXTj5Nz/MXURBz7YmtxzUZNHhHLtpfRnpCyvwntVuZKkcN4qiUK2GP3NlvU7ld6173mDPKC7P/sfDebM59gsvJccvzC79wZVXih9tt+S9WoqUZemRcWW5wkRaP4yKpIkXOV6ZEiVblNqL71PoyPX6aM0LKVafhbcLQVhl7iGNtCe20LwJiiTchblY+gVMaWSwApuLtpIb0nWrbcWsJk0u3BTcjYfTYHxP7ER4arrq5X3og5OV+xL+JhbgicIPzrnQBKRK9atIMUgmNOZ2f4yO3DA6dlhukaNYrC13uLCo/NgaPKubU2jQiXMfblpxklayuhi+tH8/C/PA2Z3UCSdktrM2vRi5R3j/kzp2czKRGBFHmhQVFgFXh6KOG+1wS8gx3wDLgYxRjOJMB1YmfZMNJGuS4NbNeAN1kbuNvAGR2dKdBF0CRnIOm9cRZp5rOnuV9bsHY1P2QuMqn6cqnZoekKGitp+J+aV7Y6P+TYTAHmbtJV+2cFSx/JfjjAvZ6W1DuEcwGZjWC+SyO0AhcQGb1HuamQo8Y8XMC/cGKbPrFeZpDZOiwyXL5TRxqTx7Lr5DqkK5mS1saZaSZU7Eou+lMQXuUbpS0P26DKj7xEKXUu5pMR0OYrc1fmFiXkbr/8FahPWSOdGSB/4uPtPm0EFmUKZIUi4EQ1ayFhq3pQmw9/K7GlpinNiWVmfmmEFDsspTSa7JBQfUOjFXCSfpHPTnQnjFJu4G5+2gjT/rTMQ8jpJv4PX2e4yYIwVTRYuvsY++auqVNMXjEkiCilXFEXOd
 yNzKHEiO
 O4yU15ro3RFnvIJprhN+PCpGLcL3hG+2mGMdtlfa8h33VxPCnzbC6pGBSbcyYbiqeLhxrCa7d/xXsxnuQgMSGdN8Lw6mSfYjAU7cNaYxRgfwwTiNCeK5qAJEsGX/aa5q1MvIDHEdAEnLwuNj137Zw1NiFlyCmYuWzWI+3+i2lAO1UgBQmsX+lTPs9sRkwBQGpsx31TuCgFVnaO+grnhQqYGeTWnPyumCvBnPPR/DQY8pHiHIoNIHSaMN6f/hzqTR4kZBckahh6Y3Vl+U7rtFe8FlwIjZuK/8hWT8LhNAMmPpCiBS6uduu6N2egSqQMUmzmD9M1ZKrS/AL1NZOc+mHbegKLXZiFs+QGYhhpUxOdZ05N8plBunGEZ19cjbWBdSTZWqB4TlWFpJI6MqVw3PaVS2EAXHUHDeASvm9vUtSKcpADXskvYMGSKpBAaCkaUe7ivfXE/RkpGs5SSvrq6VI8Sq3YfBlkoXJziOyPI5gVWbbFEO5/z+sD7ulsEc2UYKpn21An81sHEy3mN8I87odNtgYwYMDrc0VgTEtazPSEJYSzw6ub9uHl/QXyyVR0KFKU9d7djjaMWEdGKoiPjQRwpuo+OEBQj4uaHTW4qDvyi+nf7gY0KFkQwoPp6NiBFo2lE1c9qfDVhS3Yma5QCx2yc/s6oBMvXvXzsjQ4Zt9mrnzST1OfUwxhwmGj67ML1g9SjgVkRTN5K8qKt9BW91d7yCdH0gHu4RZ7bNHLC/1+zv4zoFQ9ILQ4vOdhOxHOsoYmyQEeoBg6LjjRjOoSJfDkX1Hnm8SXL9Q89J5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Delete struct pci_cap_saved_state, struct pci_cap_saved_data,
pci_dev.saved_cap_space and the helpers that managed them. Every capability
now saves its registers in the offset-indexed saved config store, so
nothing is left to find, allocate or free.

Drop pci_free_cap_save_buffers() from pci_release_capabilities();
pci_saved_config_release() already frees what the store allocated.

pci_store_saved_state() and pci_load_saved_state() no longer have to append
and consume the records of the capabilities that still had a buffer, so the
blob they exchange is now just the saved DWORDs.

struct pci_dev shrinks by 8 bytes on x86_64 (2504 to 2496).

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c   | 131 --------------------------------------------
 drivers/pci/pci.h   |  19 -------
 drivers/pci/probe.c |   1 -
 include/linux/pci.h |   1 -
 4 files changed, 152 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 5569aec9bd32..d42c232e4ab1 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1848,28 +1848,6 @@ static const u16 pcie_saved_regs[] = {
 	PCI_EXP_SLTCTL2,
 };
 
-static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
-						       u16 cap, bool extended)
-{
-	struct pci_cap_saved_state *tmp;
-
-	hlist_for_each_entry(tmp, &pci_dev->saved_cap_space, next) {
-		if (tmp->cap.cap_extended == extended && tmp->cap.cap_nr == cap)
-			return tmp;
-	}
-	return NULL;
-}
-
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap)
-{
-	return _pci_find_saved_cap(dev, cap, false);
-}
-
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev, u16 cap)
-{
-	return _pci_find_saved_cap(dev, cap, true);
-}
-
 static void pci_reserve_pcie_state(struct pci_dev *dev)
 {
 	unsigned int i;
@@ -2074,32 +2052,12 @@ EXPORT_SYMBOL(pci_restore_state);
  * @dword_map: one bit per DWORD of configuration space, set if that DWORD
  *	       was saved
  * @dword_val: saved values, in ascending configuration space offset order
- *
- * Capabilities that have not moved to the saved config store yet keep their
- * own buffer, and their records trail @dword_val until the last of those
- * buffers goes away. Both areas vary in length and only one of them can be a
- * flexible array member, so the records are reached with
- * pci_saved_state_records() rather than declared here.
  */
 struct pci_saved_state {
 	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
 	u32		dword_val[];
-	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
-/*
- * The records that follow the saved DWORDs, one per capability that still has
- * its own save buffer, terminated by an empty record.
- */
-static struct pci_cap_saved_data *
-pci_saved_state_records(struct pci_saved_state *state)
-{
-	unsigned int nr_dwords = bitmap_weight(state->dword_map,
-					       PCI_CFG_SPACE_EXP_DWORDS);
-
-	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
-}
-
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2110,8 +2068,6 @@ pci_saved_state_records(struct pci_saved_state *state)
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
 	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
-	struct pci_cap_saved_state *tmp;
-	struct pci_cap_saved_data *cap;
 	struct pci_saved_state *state;
 	unsigned int dword, i = 0;
 	size_t size;
@@ -2128,11 +2084,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	size = struct_size(state, dword_val,
 			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
 
-	/* Room for the buffers that are left, and for the terminator */
-	size += sizeof(struct pci_cap_saved_data);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
-		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
 	state = kzalloc(size, GFP_KERNEL);
 	if (!state)
 		return NULL;
@@ -2145,15 +2096,6 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
 	}
 
-	cap = pci_saved_state_records(state);
-	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
-		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
-
-		memcpy(cap, &tmp->cap, len);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
-	}
-	/* Empty record terminates the list */
-
 	return state;
 }
 EXPORT_SYMBOL_GPL(pci_store_saved_state);
@@ -2166,7 +2108,6 @@ EXPORT_SYMBOL_GPL(pci_store_saved_state);
 int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
-	struct pci_cap_saved_data *cap;
 	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
@@ -2187,19 +2128,6 @@ int pci_load_saved_state(struct pci_dev *dev,
 		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
 	}
 
-	cap = pci_saved_state_records(state);
-	while (cap->size) {
-		struct pci_cap_saved_state *tmp;
-
-		tmp = _pci_find_saved_cap(dev, cap->cap_nr, cap->cap_extended);
-		if (!tmp || tmp->cap.size != cap->size)
-			return -EINVAL;
-
-		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
-		cap = (struct pci_cap_saved_data *)((u8 *)cap +
-		       sizeof(struct pci_cap_saved_data) + cap->size);
-	}
-
 	dev->state_saved = true;
 	return 0;
 }
@@ -3707,56 +3635,6 @@ void pci_ea_init(struct pci_dev *dev)
 		offset = pci_ea_read(dev, offset);
 }
 
-static void pci_add_saved_cap(struct pci_dev *pci_dev,
-	struct pci_cap_saved_state *new_cap)
-{
-	hlist_add_head(&new_cap->next, &pci_dev->saved_cap_space);
-}
-
-/**
- * _pci_add_cap_save_buffer - allocate buffer for saving given
- *			      capability registers
- * @dev: the PCI device
- * @cap: the capability to allocate the buffer for
- * @extended: Standard or Extended capability ID
- * @size: requested size of the buffer
- */
-static int _pci_add_cap_save_buffer(struct pci_dev *dev, u16 cap,
-				    bool extended, unsigned int size)
-{
-	int pos;
-	struct pci_cap_saved_state *save_state;
-
-	if (extended)
-		pos = pci_find_ext_capability(dev, cap);
-	else
-		pos = pci_find_capability(dev, cap);
-
-	if (!pos)
-		return 0;
-
-	save_state = kzalloc(sizeof(*save_state) + size, GFP_KERNEL);
-	if (!save_state)
-		return -ENOMEM;
-
-	save_state->cap.cap_nr = cap;
-	save_state->cap.cap_extended = extended;
-	save_state->cap.size = size;
-	pci_add_saved_cap(dev, save_state);
-
-	return 0;
-}
-
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, false, size);
-}
-
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
-{
-	return _pci_add_cap_save_buffer(dev, cap, true, size);
-}
-
 /**
  * pci_reserve_cap_state - reserve room to save capability registers
  * @dev: the PCI device
@@ -3771,15 +3649,6 @@ void pci_reserve_cap_state(struct pci_dev *dev)
 	pci_reserve_vc_state(dev);
 }
 
-void pci_free_cap_save_buffers(struct pci_dev *dev)
-{
-	struct pci_cap_saved_state *tmp;
-	struct hlist_node *n;
-
-	hlist_for_each_entry_safe(tmp, n, &dev->saved_cap_space, next)
-		kfree(tmp);
-}
-
 /**
  * pci_configure_ari - enable or disable ARI forwarding
  * @dev: the PCI device
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 3f60f00b538d..9d530f2c4645 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -247,26 +247,7 @@ int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
 
-struct pci_cap_saved_data {
-	u16		cap_nr;
-	bool		cap_extended;
-	unsigned int	size;
-	u32		data[];
-};
-
-struct pci_cap_saved_state {
-	struct hlist_node		next;
-	struct pci_cap_saved_data	cap;
-};
-
 void pci_reserve_cap_state(struct pci_dev *dev);
-void pci_free_cap_save_buffers(struct pci_dev *dev);
-int pci_add_cap_save_buffer(struct pci_dev *dev, char cap, unsigned int size);
-int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
-				u16 cap, unsigned int size);
-struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
-struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
-						   u16 cap);
 
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 0ea5242fc6c6..0c5f3023b325 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2483,7 +2483,6 @@ static void pci_release_capabilities(struct pci_dev *dev)
 	pci_aer_exit(dev);
 	pci_rcec_exit(dev);
 	pci_iov_release(dev);
-	pci_free_cap_save_buffers(dev);
 	pci_saved_config_release(dev);
 }
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 7981118a6474..cf0188fda782 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -558,7 +558,6 @@ struct pci_dev {
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
 	struct pci_saved_config saved_config; /* Saved config space */
-	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
 	unsigned int	broken_cmd_compl:1;	/* No compl for some cmds */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


