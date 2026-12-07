Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F606606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRssqSbe
Received: by kanga.kvack.org (Postfix)
	id 29DE46B05BE; Mon,  7 Dec 2026 09:42:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24EFF6B05BF; Mon,  7 Dec 2026 09:42:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18C5C6B05C0; Mon,  7 Dec 2026 09:42:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F09076B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8E603406B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:30 +0000 (UTC)
X-FDA: 85517452860.06.438FEC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id C59C0180006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:42:28 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hRssqSbe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654549;
	b=l65v2+Is0PNlj8v11e2O1PxeOkXFaL2NtUMiNpEBc1QxV103DjG1g6NEqgsbpcdGRAZXQD
	RHyAeOQ1rpvRqjS9W7FZFQ546XS5fV4Des6wQPyXc7W3lbJQCNhCP198fmCMxLN/FNkZpE
	hwYWAZy5oGPFwpBpyO24LE+lTs7bQXA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654549;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VPFCWnAECc+GrNvwa7K2ymzwoLFgM/Scm+Gp1qWTxYI=;
	b=mOdNZQzXcEynGSjpSe2BznJmpmhxWntIa9nmog5EOg0CYLm/Qkj1Q53WDX/n7ylt2ik2TD
	1wMHegh0tdI4i2Ht88eiJALvw6RKiYAo2JqS3ohrGEkEkQt6e7oO9vw/HlvFRAPaA+f7Ql
	gvXAWdz4CwPsAhYZRolN71DDtWOjCVg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hRssqSbe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of a.hindborg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1803945498;
	Mon,  7 Dec 2026 14:42:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328CA1F00A13;
	Mon,  7 Dec 2026 14:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654548;
	bh=VPFCWnAECc+GrNvwa7K2ymzwoLFgM/Scm+Gp1qWTxYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hRssqSbeiK0a6aVi6v4oTvQ0X6GArb9Om8KxxvGUwCak65jzhRbJYN0YAQCPRhDBl
	 7ep6LJKBLhXkpPO1GtVNrOReydAGTUfTYWVS7ssS3t1g0WQmoXO8KzyCw+jJrLrHli
	 oVqrFHlOB6dY3lpVoQAtdZbBapQDdmYvUyPLLNgm33avvJ26UXgG+8ylS05ZFeYyVP
	 Y0nUCEqvLKhRdkdKTxVH9ou2fEOcOEj+JyubK5xCHudJ1MZSMYF0y0HE4hsRmQwji4
	 feVTJxmDzjFkn/9wJdbuaTE9dW9qLmCnp+4a+MaK0hiDfwPog8szv0ElqJg3Xq/3Fo
	 dNKZojtTMA6jg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:54 +0100
Subject: [PATCH v7 01/10] xarray: move xas_result() and xa_zero_to_null()
 to the header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xarray-entry-send-v7-1-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 Philipp Stanner <phasta@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2773; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=EPnTDAmxAQ5OjvwvkhIEk9ZzO8Jb5yacUR6i7I1/9Qg=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWoy9RPB2VL+uagoIkcjcO14A4LHeMHesWOI
 RXcnoP4idqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqAAKCRD6UCkIqsW9
 0P36D/9OutCke0z9ufw7n4PTujmokjPLY67K8P2P3how8WJ7B05IkBgzBHK6ocI8V9C6gdiRRGV
 g5cKT8IhAF+Y2RV8a1R4lb94vKE53ojgzJI4Q9G/rvlKUUYkw13hwbROw8XGWQ8KrnjclkM+PAj
 zd4fNy5/FIHERJouaoKy5k3vm0W/8RijoVkP9maYNtvbhBBvELNWBfCR7jitXp724qTkYGmqehz
 399ntx5cpLqN2PzfyMgNnRokF9yst5XkIuoLP+U+sGWkVQoJff7EUCHWZWfl+PeVyRjg/5dz0bf
 XSXN7hH9vmZyzQ5S1O/wo1P28Jf+ZuWSTKezhxPFYH9nhEOHIkAhtAP3UyrP7vUxMQ3YFANpiWs
 Bj5BLnzK/v9YhD6vqAOEsdB5a1YTrBNSiirn95bntqH6vyEMkrsvaEKKGyFVYhtyCh3CIDHZpaH
 PWrWMgEG8HecfHV1cOW9VxlRtl+wp9IAk2zTIex8sv56ba/wvCSGyilMwVz78MViyAQI/f5pbSH
 aPE/LFJlJLUKYlNAbp8ytqR8Nsmerwm9o9WBvISeElABH7xqtIPz49zwLfOjwRkYYyf4IhkQP1Y
 LQy63WkNsaK4OaN+OzaCLLuJBbCm+I9RpCT/3n5/aZoNQ4Xnx1ykOZmwGPDRf+JqHxNIcIq+6D8
 YzMiGm/WIry+30Q==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sih6oxcmbcujqyjexowdhcisu3bs9gfb
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C59C0180006
X-HE-Tag: 1796654548-684648
X-HE-Meta: U2FsdGVkX1/XyLxmsMlsPXlYxExcKg1gBDCBDwvxpb3puuntUvxYyCd0PXymJMPT/MbxVaeY8qbJ773FYldhQMaQ9Mb0RkRH4qheleyA5OKT338z2RGPFrxUFMZs0mVnh/3ZLZClPhemA1qlPegcctbMoKWtLjjVikVG6MaKLMfhulTjUhpe9aiZPPH5B8P50pR2DRzi+AEHbJvrn27tYBHURUMJHmO1PjmKz4GhsnlxZ+KP76EYjfGPI4lOSMha21/e6U87yvMSI9/lmnetWLrhXBC6PYngtXEPZEjUtcWq0GtMUYSSKOR+ff/neoOaJa4KtAhP4W93Ojf1PmD0t76Og0MussodQ61WVjwZQCqxopLPTjv9MKMpp0Ar1Nf2lDBq/VrEh/SQfpvy8ZgoZZRgUZhmoO3d1hSPdMiLNpbSao5wxTUq+4ADPyCy0ItNW8PP6ILN9Karim7araIa8N6bRxnZS0xG9B+pu3GQt8P1LUwk+jtc2he8SL/X6x+EPvMDR+0nEa3Dj5h7P1ZAE4oSIlWnsE+o1yE0uvc14bNjTI20cFRvv4ycQezkPGA+5U3v+2koXZXMOE3uSXgYuPoLQd5aoFrML+utQWFfReKuEugzhsYU04SxZJfq97BFpTyLf4SxoB4CW0bmkFxbOcQFh3i77jFt98Yzd8g+gbGHI5S+RF8IsSMeQrLKigP1EeeiXjUpvUViNzOQn1WUkkA9eyI/H+d7hkrqTKbO3IwhdgJoTyurghfsyCngtuLa2dYVjYrHYmNFjhY73bg7wEdpkDkBWu++ZJtTYtKS/WO6ZU//zezG7bmVOfolP3ofUgpTTYv9+ZoAqyUfrK2VecmYO5BZi4pqbguZjYG/tdkKB8hwfbQCPfnwaN6Kl+fIEpy76ncFbgmfVnOQpBO3KU+q/3wNFpMETqOB1OsaqnI8mJyyXv5bCGs7yZoip2OEM+15zetOqxU97cb4TWK
 XyLpNo0g
 iM+t48xmLF57U4dZw3uK6ZnozoHq4RjKaWChlSYwIxa0OLgCsmlmBrO/Xge4VgWGm5pJkNhBvai7KAu/TlVMDGAdjqu/gfQ6OIkd9bpynbbhs+FI3AYw/ff7Z8+8fyUik0puG+lu9L+j1TwVYSnzG4r6Fukb/3JjnRH0xOPDbfRH9ly5Ke3e8w4dUBh33bokOJxveJhyreleaSfXiA5C39kkiA2fGWgIzZTWS7Mn7okEejDPHlLsCo7GikjPFV35a/NMym0h0YQEFyiNFOt+LNoSvCzP21bouK29Cg91zscRH12XVIeggFIWamQPj7ruYaZnkkBUFKr/denQpw8d0VdlK9B6fR6xbrf+fbfpj+ryiGN/iKzplelwuPRyv/EwPOjvdTHZB4bqt+j++ScK2ZMRsYcdMyK1e8V/LYzzh3QaSOTAVZaJpTKx5LvbKJl+biq/24R4SiVbvzMDGuqvyNOwxBaueXr3Bv1LQz6ZdLMuOzbjlKSKz6bZs/XnFo2ddNL8V2BMteA8O8Ko=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions xas_result() and xa_zero_to_null() are static in
lib/xarray.c. Upcoming Rust XArray changes need to call them from
Rust helper functions. Move them to include/linux/xarray.h as static
inline functions, following the approach of commit 79ada2ae6615
("xarray: extract helper from __xa_{insert,cmpxchg}").

No functional change.

Suggested-by: Tamir Duberstein <tamird@kernel.org>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 include/linux/xarray.h | 26 ++++++++++++++++++++++++++
 lib/xarray.c           | 12 ------------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..db2520864aaa 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -191,6 +191,17 @@ static inline bool xa_is_zero(const void *entry)
 	return unlikely(entry == XA_ZERO_ENTRY);
 }
 
+/**
+ * xa_zero_to_null() - Convert an internal zero entry into a NULL pointer.
+ * @entry: XArray entry.
+ *
+ * Return: %NULL if @entry is a zero entry, @entry otherwise.
+ */
+static inline void *xa_zero_to_null(void *entry)
+{
+	return xa_is_zero(entry) ? NULL : entry;
+}
+
 /**
  * xa_is_err() - Report whether an XArray operation returned an error
  * @entry: Result from calling an XArray function
@@ -1437,6 +1448,21 @@ static inline int xas_error(const struct xa_state *xas)
 	return xa_err(xas->xa_node);
 }
 
+/**
+ * xas_result() - Extract the result of an XArray operation.
+ * @xas: XArray operation state.
+ * @curr: Entry returned by the operation.
+ *
+ * Return: @curr if the operation succeeded, the error encoded in @xas
+ * otherwise.
+ */
+static inline void *xas_result(struct xa_state *xas, void *curr)
+{
+	if (xas_error(xas))
+		curr = xas->xa_node;
+	return curr;
+}
+
 /**
  * xas_set_err() - Note an error in the xa_state.
  * @xas: XArray operation state.
diff --git a/lib/xarray.c b/lib/xarray.c
index bfe7bef80f34..49fbec5f6c38 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -437,11 +437,6 @@ static unsigned long max_index(void *entry)
 	return (XA_CHUNK_SIZE << xa_to_node(entry)->shift) - 1;
 }
 
-static inline void *xa_zero_to_null(void *entry)
-{
-	return xa_is_zero(entry) ? NULL : entry;
-}
-
 static void xas_shrink(struct xa_state *xas)
 {
 	struct xarray *xa = xas->xa;
@@ -1627,13 +1622,6 @@ void *xa_load(struct xarray *xa, unsigned long index)
 }
 EXPORT_SYMBOL(xa_load);
 
-static void *xas_result(struct xa_state *xas, void *curr)
-{
-	if (xas_error(xas))
-		curr = xas->xa_node;
-	return curr;
-}
-
 /**
  * __xa_erase() - Erase this entry from the XArray while locked.
  * @xa: XArray.

-- 
2.54.0



