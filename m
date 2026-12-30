Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44DB8606A682
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3sOue2q
Received: by kanga.kvack.org (Postfix)
	id DC3916B05D1; Wed, 30 Dec 2026 08:40:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D74D26B05D3; Wed, 30 Dec 2026 08:40:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C63BF6B05D4; Wed, 30 Dec 2026 08:40:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 94E236B05D1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:40:03 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 01A0A1C4639
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:40:02 +0000 (UTC)
X-FDA: 85600757886.03.1DAD0BB
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id 45798180016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:40:01 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P3sOue2q;
	spf=pass (imf16.hostedemail.com: domain of shreeramrahul94@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=shreeramrahul94@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798638001;
	b=P0b/MEM2ppEDIOvguNjxWeynQG+hsBiDLV+LTWzOffvpsmaPaZIHNs72kBIll78V0kDlF1
	Dyi2LQ1NlxHTcOOKxIrIc/M9OvCe+0pf1Mus4hAgf9zYvthcpkSjE0Vt8HS6lBFUJaI4LE
	50xsTWQgylDaaa/SbO0nN5f4u3KkU2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798638001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
	b=TSX0GU/fnkK8YE2gr36PUK6gum1QZAUmE5JWFve9iyaqZgB6hKrtdEkeflWMnOUPPprJHq
	sfTYcSxwPdfWdpJDh8Dyjs1bryAxfjRUIxnIA+Xexp6YIESa6lfaAsEz66qFg7/mxf/EQM
	tlRbe6A3GNDx25QsuD9cVcsuAVbvAx4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=P3sOue2q;
	spf=pass (imf16.hostedemail.com: domain of shreeramrahul94@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=shreeramrahul94@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16971137eec.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798638000; x=1799242800; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
        b=P3sOue2q0V2VJD6luCLSSlcNuKZ6TtOBVL/cvTene3DVLWzmB6NCDjh9UP898fc/MY
         BtZj3hE3VU/OMRm/knBkDuYqvLBrtcottBpIrJhQlxnh9MDgLN90NbuWm+eyRM5k+S5g
         i0fRI/+aze6rIlswBbkk2gQMq1XOQFZ3UJHPNVzThJDMreksGq7dyVIvHZJ8JXHZC+Qm
         8p4Hb4XMQpkbwRFv1bNNg2l8LaDKQ+QQ1vT+VZR120oax++MPQeqUfLwWmdXFEW3Uhr0
         nhTvvmMR18jsXSVXN36QUuONzvufGuQUDIetv2IuKZKFq6ogt+8rkTusY1MlOsvROk2e
         MXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798638000; x=1799242800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcZyQT4doEqFCeIEsGtR8On9gGosYKKVZFjIVXRNl+g=;
        b=xYBqF+FL4jYRYasiXn48tF3vbEprtpHO/hWdTqjJ4zyb5fl3TTf4WBXuCnPqC4ZUKR
         tX4qFR/EdPU6qw27xrAJE9NyEr2fYWumBR9ARAl5p2YNASTLJ4OF/ZEVthx0czrNal26
         yVX3xrLMB2oB5BvM6XAKi8bUAcxcK0kL/FIKzJiugH62gWFrU0+rgU2iijDsvZQypnw7
         tEANSPBPyHjv0JhV/rLH3R+sZsT60JbvCyatHjmNsUtrhbbQq/0UyJ7OiBPNlVW3mD/b
         GQ6+0wBfjG0/8lbgEb/rh0NEUDpt0Nvq1jhwsxcB6vYpYGArp+Ahgjb7lBZV+9hitFTc
         e6tg==
X-Forwarded-Encrypted: i=1; AL+hErFu8/3FFHhHXM9RoDkLgpITc7R5Ra/fk/78Ed701/vfodSVEjA9DcW4nv3xxKk6TzH1X/pV2j1MSA==@kvack.org
X-Gm-Message-State: AB4q+uE7Hp2qmyduyD07ATB3HMCbyiWIhsJoAYO0UdqoPm1z6UtUpAV1
	daIsAYmbyrolbLyyx1+wxgGWYyk7zAoA6X78dpcjeSMmL7i6h/EZE83L
X-Gm-Gg: AZFdTZdqcMGYU1O2E5Ia7RzTfBg2jMKoPGm7H/Wu9BMCtTLaPqUwJ8qCEvtJNf0KdMD
	Le67BzpOyvJmna9mmFHR/TIk6Yrjn9Xz2ve/vlsvXsBr/tLbXuZC1GjiNPyrLkrgtlqHkG5LEXs
	RqzXkSqpLin9BLjbp8U6RiqOEISinzuesAmc7h99BLUqVh+SfZZbU34msKKqnTh0Ka7nldrwLtY
	JlE7at5Snt5dewN8GM+JqyhcKD/holJj3/rIlyQO9rr8rVmyB6XgGz2ygdW2gxy4Fz4kmfQwIKh
	FiPc/pulBktdwcY6jB+5kJYe13zo9y4VbhTa7MkeRQSFV/Qquqri9XesNMve4AgOUgwWo086yvT
	hE83Qq1mTGfjG19ojPpzmXc8ZVaTJ0b/543wZ1yrwodixveSfQsPUd62uD6lXsuGO4sZa6ngyKz
	LWNpNfCcCt2+sEG6hmTBN8uN1MUp0eG/s7KkfsDt1csQm01MNrwh0ZVSWAeY6WMREJOD+qsjl6b
	YHkkHDLynj1z72RqFQK2B7xkz8S2Et8InlkDCabl5wQMP/EaN/bfmjgUim5Kzo+bhJEw3p4T43d
	9EgCsalNUvJr1HLxg/8XWKiRjr+YJw/BJsUImwR5ZAQY9WP3aLHF8hZ3a9f2
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id 5a478bee46e88-38d2e62b90bmr25119871eec.24.1798637999578;
        Wed, 30 Dec 2026 05:39:59 -0800 (PST)
Received: from Hruday.lan ([2409:40f2:2081:9cad:66c9:453d:49a7:f53e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm70569629eec.11.2026.12.30.05.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:39:59 -0800 (PST)
From: Hruday Rao <shreeramrahul94@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R . Howlett" <liam@infradead.org>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hruday Rao <shreeramrahul94@gmail.com>,
	syzbot+caa2ebc5f1f594970675@syzkaller.appspotmail.com
Subject: [PATCH] maple_tree: use WRITE_ONCE()/READ_ONCE() for dead node parent
Date: Wed, 30 Dec 2026 19:08:28 +0530
Message-ID: <20261230133828.12486-1-shreeramrahul94@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 45798180016
X-Rspam-User:
X-Stat-Signature: hio1noubhg4a5uzhxqhixgi695j5w6pf
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798638001-723835
X-HE-Meta: U2FsdGVkX1+/GqxasgLT/qrjGv3/HOpJsxSnZfpXF1HlhYDyxfQ4nsqcxYzpJhBVkucd2E+tbKiA0VxwH09t0aRVOKSG6vGeurU4Z/ncVGHjishIg1tReXcNi7ThtS+M41y2gf/ia3EaKUR9V9J7Npd2lGG4pMW/XTOnVEpLKR//XFa0D4AJ9v8O9Vl7Yyx48KR088Vlvmhem2QorvuZdoJCQUVXWxJ/1OwBq+9k4kpDMHsHn4vnl9q2MIyDAvCA+F892i+Jo43mhxOp3ZIAV31QlJjE1o9nBnjXqrOMWsYhA4eLgCxYSF0qJJ634ni/kduxqazA3UzpLDJoXtFLwvpI4ktUVgiE2WoTlS6E0f1dgg6a1PN09FK/ncx4SDgzRG93QpieZjvMLbGOmi5FxZ3tNXoFMX0CqYSAHyZxFPKX67jPO5dmKcCy2PzrWHVHr1xlNR6OBbextlqLiDUPfnytst03oYtdoeCZ792G+7iPjAu43klldwgvEr5Sxdo5R7i6H4nuWLcNxKLl7rX0suz4/IHI0yAjXtyeElPDdRmsdb1TX/FY0Pd5I5SGq0g2+P9gZbyNQLP+Irwrek0xriNj/G8EXCPhzVtgwrjQz72ffo6SIB/qStIBm7qT0ALfLV8xujl22E25D0QNol07N2TAAD/X9kmHWGfCWGQWKenIMbb5jN4qlFkGFXq8zjxSxDKretbyskEwDv2csNIvS4w5SLTjmce1MkDTce2etWDaLzI0W+IeijrhBg0MYCN0gfej74vDvOHJ5iZ94kM8z0tMwr0pynrT/IgH3Y+TiEEqW5n6fbOb/kgLLWFIprKq8NymnufJd3c6FESeNLZw/HtKVD6kmL7wlDtvUyvVCE5QVIX9yH/TLKv/R6UZt2rWto9fqbfzcVDcOy8eiwzkCGOmnTUeP/aTZZhle7W1DhBDiqChYRtyoxZmPIa0mrKWco/T3JReKTxPDdP1izl
 KyjlNIDD
 jByy1QRv0zwvhjKyiwKPOQ4fkYz8nTyMqx60vRdBvD+cN/2JjoinKClHYg6HZY0Xfwq+D3m0xhW2KBfAe1cV8XvJk2g8E7Y0N1eRB3sDuThG/+v9712P2VqSMY9h7330FzTbtDoIgcZP6885ncApcQVMzneP552BzE4Yzw4PFs5Y6HS04+iApAt20Ppsn1Cn5IIXVQQykYjHYAGTh3xxRPV0ba4Czbny8fogIoPtO/bcfgm8/J7LyQ8NrzSQrOiHCPPe3yl78U2YYeJW2ftWfJqsbriYCckBeWFUQJzi7nIvllUJqVdUDGyJzTBi1MTnoBHCENEVtqPVamO8Wap21/zj+7+QxCM8f+BtcuYp+IahVutZtIzNMNlgQSgqPBZrrPoK7aIiKNeBPWJguy2UYZC1cgLC7SQ6W4VOIWRJkMqoiwC5hhFfqigDQlvhOmbVyWngxtAr7Rgjb1Ft2pBqICd2uv9NsVIpWqcKY5RYTtAp8ReTJFAlspSwLfePIVu27V6LxPXDebfH59Pe4rJHUzmJWbOc/t7aowacve35ltMB6E/YdEBdHvub27p6iiuEKbwebHGwIdJJMUCjw5vuFojHyDnDcLazvyNdUkCqwNWe4fyDgYQSxzWonsYQsxrvzTQYfDAODMR0pTFiQBNzR60D15Xr3iOnRgG0yD7tTlEouI/LL61va2nEayieMzBr6E65rKZp2LJVBKwlyUe7/dqqGGJUTs6LtV95mvgC+jsgPpTkYXQlxyurUtxLnBKyk7yogXxCjHCBu5xWLh/Nl/zYStsvm5FhBR3+nUnzAzbyzQechzk4qv03nUZ+zfU/ZPl6Va/iIiAUl7/T80OlGh8eT8xspfk27kbEKAOrvPCErRjwiYEMeR3EB2i5hR17hiV5Vn0NDXy+LPeR9ednnsIYQbRYuF0nlZraaoMEQd84ESO/5QEkjNl2DhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KCSAN reports a data race on node->parent between mte_set_node_dead()
and ma_dead_node() when a writer replaces a node in an RCU-enabled
maple tree concurrently with a lockless reader in mtree_load():

  write to 0xffff88810493bb00 of 8 bytes by task 3643 on cpu 1:
   mte_set_node_dead lib/maple_tree.c:305 [inline]
   mas_put_in_tree lib/maple_tree.c:1652 [inline]
   mas_replace_node lib/maple_tree.c:1667 [inline]
   mas_wr_node_store lib/maple_tree.c:3276 [inline]
   mas_wr_store_entry+0x3c1f/0x5ac0 lib/maple_tree.c:3606

  read to 0xffff88810493bb00 of 8 bytes by task 3646 on cpu 0:
   ma_dead_node lib/maple_tree.c:505 [inline]
   mtree_lookup_walk lib/maple_tree.c:3049 [inline]
   mtree_load+0x3fd/0x600 lib/maple_tree.c:5822

  value changed: 0xffff888100b7f70e -> 0xffff88810493bb00

mte_set_node_dead() stores a self-pointer into node->parent before
smp_wmb(), and ma_dead_node() loads node->parent after smp_rmb() to
detect whether a node was retired while the reader inspected its pivots
and slots.  Using plain accesses allows the compiler to tear, reload,
or cache node->parent, breaking LKMM pairing guarantees for the
barriers and triggering KCSAN.

Use WRITE_ONCE() in mte_set_node_dead() and READ_ONCE() in
ma_dead_node() to mark both sides of the concurrent access.  Keep
smp_wmb() after the write and smp_rmb() before the read because the
ordering protects subsequent writes reusing the dead node (e.g. via
kfree_rcu() or mat_add()) and prior reads of its pivots and slots.

Reported-by: syzbot+caa2ebc5f1f594970675@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=caa2ebc5f1f594970675
Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Hruday Rao <shreeramrahul94@gmail.com>
---
 lib/maple_tree.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1b40d9..d3939ad96eed 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -302,7 +302,9 @@ static inline struct maple_node *mas_mn(const struct ma_state *mas)
  */
 static inline void mte_set_node_dead(struct maple_enode *mn)
 {
-	mte_to_node(mn)->parent = ma_parent_ptr(mte_to_node(mn));
+	struct maple_node *node = mte_to_node(mn);
+
+	WRITE_ONCE(node->parent, ma_parent_ptr(node));
 	smp_wmb(); /* Needed for RCU */
 }
 
@@ -502,7 +504,8 @@ static __always_inline bool ma_dead_node(const struct maple_node *node)
 
 	/* Do not reorder reads from the node prior to the parent check */
 	smp_rmb();
-	parent = (void *)((unsigned long) node->parent & ~MAPLE_NODE_MASK);
+	parent = (void *)((unsigned long)READ_ONCE(node->parent) &
+			  ~MAPLE_NODE_MASK);
 	return (parent == node);
 }
 
-- 
2.43.0


