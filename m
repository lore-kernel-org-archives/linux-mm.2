Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9D1C606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Udq+OgQy
Received: by kanga.kvack.org (Postfix)
	id 8EF7F6B05B2; Mon, 30 Nov 2026 23:21:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C5F36B05B3; Mon, 30 Nov 2026 23:21:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B5746B05B4; Mon, 30 Nov 2026 23:21:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A1F06B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:21:11 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BB74740B25
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:21:10 +0000 (UTC)
X-FDA: 85494114300.28.A9CDB06
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf04.hostedemail.com (Postfix) with ESMTP id E3BE940004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:21:08 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Udq+OgQy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of yusq77@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=yusq77@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796098869;
	b=qv3+wL7N084mwQBVoUTmQtmJVon4SkRhgRJP8p57ZEYdLRmIqQl3P6ZlVT5EcDBwXmqI80
	0TfFeXJzAkgibVFCg5cEBmXJBJaSY5V884Xige1+d4/Zn2r0kEkz3bqMznUb1821th/XlN
	qF773RZyROfvw5e/7fovKeMItWEArmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796098869;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
	b=1LZIKKovcDhkcVbtZ/nvUmwNYWCrer8hnhUpJPC2SVdS2gbZJ9m7nPp3wtsKAQC9dn4+5B
	i/UlT2s5yMHk2nWd4uMuXFai81s6lF/eqNq/dl8H+8knLQR8Ln6dOCCl+r7v8dyRmHBUnL
	9NogDda156m9Mjce26HulsdyzMwi1s0=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Udq+OgQy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of yusq77@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=yusq77@gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso5477267a91.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098868; x=1796703668; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
        b=Udq+OgQyG5ES1AOGJNvUMHfnJdjcXjVlVc2leJFZN9YbDPLhHFl0knTNGNqJN5Gym7
         xUbbAec6LQ3CSqBnKoHjXEdpC0Jt47pU54dR7aZPWCTvaD+YMDzieogrRGbxuy+El4QE
         K2cOlVPcne6+q+enzI7L32qOllWYIb8HKMxXaglX9DRrimPAzfJS4W/Ubc7JZIp8dQsa
         DkBYChehU0NxpwR7vrKhy2td/En+f37ybb+U3xePUma8A4kB9ALcdsgLOr4U7ywjeGdV
         TEeJyJceC29hdnXBaW3vZ4awaq53tjmWtQDdQ0zZIJifratudkcRdWvv3Yq0UgrSMhSM
         OztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098868; x=1796703668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nORWfMZSQQzuMDK5qharpXaPcx/h7IRWqKu23ER7IfU=;
        b=HF5id+VSWq3CJdFBXqkeg253VgQGzrnVlnwLFc9VkyCAzUnPsyK+qFjY1LPl7w94Qu
         MYTC8QA+iaD2M055Szf8Zf6UWJ+Sb5W69dUVyi7B1IXIrZ/lqT1C979l6lRgDp/8lCHA
         YeDfgsruGccP3AnnUHsEvGc0uih5sx5nJdzN9eae4PCq78f5hKFerowOhI0LXkjyAbZ/
         ucm0k3H0jaXd5rzwkomCp/fVyikHWLFnC3vCUM888+ybjD8k3Cz9zshFfPUjt5Xk/a/x
         CrIyoyqMT20v4bU8BeB2u2cKNTHuZ1Z7FCPCukN19+fGw0cShk9K5ts8dlPMt5mnZMW3
         yeyA==
X-Forwarded-Encrypted: i=1; AL+hErGbPep5plXI9pmL9yzrWe/iuZSjmxnUxvejysbS75OW8Fnyl2z/+iZ7DnjFJnf+bdX3TZJ0zfohNA==@kvack.org
X-Gm-Message-State: APuU4Z/g9Zt/1A7eZWLiMBkGlkpMs3D5gc8wQrVsEyHZex9O/PQW6c3t
	n6OiznVa4GOCR2QmabNCBkFC7y6fScig+FLIi44JXVVJZGcjyNsNY/AE
X-Gm-Gg: AZFdTZfjaS5XqGQ7dg1vUhC3eLmLZN7fqT6rgVLiTXxZ2Vix5PsbqjplpRtUtYno551
	Us0cO8cD+lJvbKYSbEq7F3LD0myxzaJFcETlv8KpuIzvSuv5T6O2O1aR7Ohbak/2wH69tsJGnIp
	bcspuMu4n9C8SmmmupEp+O17mwimGBc9JRpWA3Wt6fLfUoSJl5pvRJlvej5V/dCHhKd6OcjmiU1
	ewg2aBAo0AS3yByqt0QF0idQiA6Rtl0TkIexTlhPh8O2KFsH6305PiUMPOcVwsmyWQkGMB0ce8W
	vDVy5KBNgD4j4DTMHWEBAlUZuN1jUgGYDp1zEL+p6vWnMvjY6z7oGkhsz1JzdN9YZGfGw6ZvOaG
	C3tXiaQg8Fpf00M6x7Ut2kWmVWzqPlg3Y7vd2S6bqyTY96u1fEVAmK3MYY/YJP+jQ5wtzantEpT
	uX9ZsUbXNDwGaVBJQobryg2L/1N0ZQBcl7KoFgOG4AffCXif0QS+ljgbqQULiiKw+bklVS8MhFd
	ZnreJKHegVCBRI8u/ww98xRYoPHSE8Wd4FCqO+IgRW/idK6rRp6rIdqv1LvXvGE4X9lKDK4pi8J
	PvGwgGJs+4uTGGcx+SGPmOyHHuzKb1IM
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr50458549a91.23.1796098867432;
        Mon, 30 Nov 2026 20:21:07 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.215.191])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm9297127a12.25.2026.11.30.20.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:21:07 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Vlastimil Babka <vbabka@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH v2] rust: alloc: reject non-online NUMA nodes in allocator
Date: Tue,  1 Dec 2026 12:20:38 +0800
Message-ID: <20261201042038.107187-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261120021633.12274-1-yusq77@gmail.com>
References: <20261120021633.12274-1-yusq77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5fw3km36c9xqc8yfc71uumk3yc4fqhp8
X-Rspam-User:
X-Rspamd-Queue-Id: E3BE940004
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796098868-364170
X-HE-Meta: U2FsdGVkX1809yRwhloCzd1nabKUYu2wKgkvidkMVkteLvpwJyw5WsuxirgshyCI/OKdXUi06NwVtIOJj6NuMkQGuNjp2TrXgjOyW0Vk3PCEzy6sg0DtUN5uioBdSbxo/AspQS90WSCRp/JzB+ED79ffEoLjU807qoN4QWitzloY+ab1xKZe16TnslRodmZ2LVELZR00G+xiAmKbPhWiAfife1XCSHnlAOBHmyc0Pt4jZNc2m3GdxUNuJbaRocxdsGOPDoY5zDu7tV2LkmeFVua6iMuc0/O2Zejq6BWQ++ilJqFRQ1aAGtt3SP8phlaonsCK8JtBfTJ+vmM9/yJEhYDw3qAOf1aYGOU9Q4Nn0dwC3BLlEo9HGAUKkAcsf8YHjBREScdmaiDjJK+zUIyhMsiBIaFeUzs9Pcdyb0kIjLNHcDTwWrr9Bct9UUZIHWlY0PTbBzgrOT20+A/QRr0PlD1/k/2m+jYrAn7zeJFp7rgDTFJIghHYJfoY8clVglC5BkW+lxPiS2K92yrHYxNHVGBCe/7C9QgaWcJR7UQiDGlo9RhPooUFdzUjL56Cl3GPAc5XBm9msDofOLWD1o7yy10xOo2mjIBtpAWOqS405kU71ZrmHE6KKj8WAb2yODUlRTvth5bhgTkbmAKHmaknJzoOb4frwpryxNtc7kzRbjkzsJW4w918MQRWM/Uw8T6WYm1bKqek8TJQbvGxWLx9PkMulX2V+Ep3ntGAMmEg1V25tHgY8TvktwMRvSDw5NkguCYotXdgJCRRH8C3/idVnumjaAaQuL1MpZ+q0da0zStCI5ruBHZYbHXiMFYMl+r85KTXaz7D+riyAleneN58/Bcg0YLL5Ye9oU0hOravJlKtqTNlUb7TxLOyrM1jtGTz72F3k2LNzmreXxPjAVRZjh1qWCZnUfFuTdSuub4az6iehr2xPh67ApZ6M8E1ANE69lqRTeXH+ZRMZas7EeK
 u81/0OrN
 cPMjqognv6KFMpnO5Ifp7bqEbEtvQaIDe7hKZITqRkKKPYbs1OjFvIA0upGoOlBs3opPxqFBgcVDyRJ8HdVdeB3Kfj/RWh6I4a9jAZ5h1GfW/zboidwY2C4JCcdaQ0PBUb0RQvR1+tZA1G53pFK4WV2tM5bnujR0PA4NxXwek9Xxg8wheJdlZtJpzlP1bNQeFStMe9drFAX1tzqMVvKOZVe1mF82e8on/vdXxl8dHpD+TEh0voi7jGSUUnYvPCktJZZTX1gbT0mC2IR19NEbwHub7Cvsp4ZL9jxXNJ2H2zSRjzcSOSNnvKolM5EhEbq1qV31oWbGDXxCPP17uWiBpFap0+8PJgCq3OFHNLdNCPc82K4obBHCHVcgDNur5gZE2/1G8lccyoFIGlagTLDx9UFrqCuKVWRaAPkjF1r6IQ+ygrfUPZKRK7WaHep9hP266XSF/PRTKipL60IgJtL4CS/zehOaQLNDKgnn+R3We/U/hsCER4DYI6nd0ufJgzRvHjJPUyjPCu/3bP5FKdF1E5ULaDPQRMg3JFY5KkoB8drpLIjZpvikgq0fuQEfEDeSh9AsUcmd3yJklGFN3PIMXrdx70KyppAq6BuCxhgCmrKGlsGDHNiGerFjPYgf9HNgbl9kaJ6M0209moCX95vttvSXNXRgApWMyTFxWg2zzBH0Fg80=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NumaNode::new() only checks that the id is in [0, MAX_NUMNODES).
NODE_DATA is allocated for possible nodes (free_area_init /
for_each_node). A never-possible id in that range therefore has
NODE_DATA(nid) == NULL, and forwarding it into
k[v]realloc_node_align() can GPF.

Node offlining does not free NODE_DATA; the NULL path is the
never-initialized case, not hot-offline. Checking node_online() at
the shared ReallocFunc boundary rejects never-possible ids (they are
never online) and also offline nodes, matching the C-side
warn_if_node_offline() policy for nonzero allocations. Leave
NUMA_NO_NODE and zero-sized free/realloc paths unchanged.

Fixes: 7760b6421b6c ("rust: add support for NUMA ids in allocations")
Cc: stable@vger.kernel.org
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1263

Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
Changes in v2:
- Correct the rationale: offlining does not free NODE_DATA; the NULL
  dereference is from never-possible ids in [0, MAX_NUMNODES) that never
  got NODE_DATA initialized.
- Update the ReallocFunc comment accordingly; keep node_online() (rejects
  never-possible ids and matches warn_if_node_offline()).

 rust/helpers/mm.c              |  6 ++++++
 rust/kernel/alloc/allocator.rs | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/rust/helpers/mm.c b/rust/helpers/mm.c
index b5540997bd20..b61e54e16d2e 100644
--- a/rust/helpers/mm.c
+++ b/rust/helpers/mm.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/mm.h>
+#include <linux/nodemask.h>
 #include <linux/sched/mm.h>
 
 __rust_helper void rust_helper_mmgrab(struct mm_struct *mm)
@@ -38,6 +39,11 @@ __rust_helper void rust_helper_mmap_read_unlock(struct mm_struct *mm)
 	mmap_read_unlock(mm);
 }
 
+__rust_helper bool rust_helper_node_online(int nid)
+{
+	return node_online(nid);
+}
+
 __rust_helper struct vm_area_struct *
 rust_helper_vma_lookup(struct mm_struct *mm, unsigned long addr)
 {
diff --git a/rust/kernel/alloc/allocator.rs b/rust/kernel/alloc/allocator.rs
index cd4203f27aed..9bd85f2d3163 100644
--- a/rust/kernel/alloc/allocator.rs
+++ b/rust/kernel/alloc/allocator.rs
@@ -101,6 +101,23 @@ unsafe fn call(
         nid: NumaNode,
     ) -> Result<NonNull<[u8]>, AllocError> {
         let size = layout.size();
+
+        // `NumaNode::new` only validates `[0, MAX_NUMNODES)`. `NODE_DATA` is
+        // initialized for possible nodes, so a never-possible id in that range
+        // has `NODE_DATA(nid) == NULL` and can GPF in `k[v]realloc_node_align()`.
+        // Offlining a node does not free `NODE_DATA`; `node_online` still rejects
+        // never-possible ids (they are never online) and matches the C-side
+        // `warn_if_node_offline()` policy for nonzero allocations. Keep
+        // `NUMA_NO_NODE` and zero-sized free/realloc paths unchanged.
+        if size != 0 && nid != NumaNode::NO_NODE {
+            // SAFETY: The helper only reads the kernel's online-node mask. `nid`
+            // is either `NUMA_NO_NODE` (excluded above) or a value in
+            // `[0, MAX_NUMNODES)` from `NumaNode::new`.
+            if !unsafe { bindings::node_online(nid.0) } {
+                return Err(AllocError);
+            }
+        }
+
         let ptr = match ptr {
             Some(ptr) => {
                 if old_layout.size() == 0 {
@@ -116,6 +133,7 @@ unsafe fn call(
         // - `self.0` is one of `krealloc`, `vrealloc`, `kvrealloc` and thus only requires that
         //   `ptr` is NULL or valid.
         // - `ptr` is either NULL or valid by the safety requirements of this function.
+        // - For nonzero allocations with a specific node, `nid` was checked online above.
         //
         // GUARANTEE:
         // - `self.0` is one of `krealloc`, `vrealloc`, `kvrealloc`.
-- 
2.55.0


