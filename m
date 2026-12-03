Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFFDD606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OKWaBjEa
Received: by kanga.kvack.org (Postfix)
	id 985276B05C6; Wed,  2 Dec 2026 20:26:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95B806B05C7; Wed,  2 Dec 2026 20:26:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FCBE6B05C8; Wed,  2 Dec 2026 20:26:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1E9066B05C6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:26:06 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A2925A7980
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:05 +0000 (UTC)
X-FDA: 85500930690.24.13A5F68
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 06FF640002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:26:03 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=OKWaBjEa;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796261164;
	b=7581Pb+W1SUy/blSbDkFGvj7iLdthPLc+TEBJWal/bxiptzHCRUopjZskRXs7GzEWiViuV
	nOVl/Rv0jrd7ZgJJK8EO6Z4xjA5MzV6gJyZhKBSIDi+5T1Cj2kZcLn3u1OeywqySS7MAWT
	kTxEYYkbeSpl/PqyUQiodY5Ezhg1vsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796261164;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=oXENLBQoCydto8lDOdHX/iDcnvGNyq9tvPUt5nANG9Q=;
	b=ZKgzx27m6q6slEyV2sWLxeVrJhvtvRggocsyoc3xsIiTh1/21Fj87r3Ysvk+gKv1X9Z9HT
	xubHgFvoodHF4six1ZbyAsXcFTJ/CzPYdy94SHFw5339tSm0RDvfSMGJk4xxMQyxfqB0jL
	j0uOvPTrJTAVZpLG/Y0+nECtRBZUwRY=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=OKWaBjEa;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2ABC342394;
	Thu,  3 Dec 2026 01:26:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED48E1F000C1;
	Thu,  3 Dec 2026 01:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796261163;
	bh=oXENLBQoCydto8lDOdHX/iDcnvGNyq9tvPUt5nANG9Q=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=OKWaBjEaLC9MmOkfGYXjk1vcCN3MVqOEIRXyDZdDPmiSakvUw5nF6+DPUegExGR6X
	 88QPP7JI5Os/ZjM/IIVUZdGe6TMGpzRIgmOguWiENv3GF26F60sgfSDR29JGJFCnsZ
	 YO61To8HmrMFQyt5BIg1HoJDdxEDRJ9FNHAO4cgw=
Date: Wed, 02 Dec 2026 17:26:02 -0800
To: Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Qian Xiao <heyheyco@gmail.com>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <b0bf98a720f546f69ae25ce7a9ebf702.1@linux-foundation.org>
In-Reply-To: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
References: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
Subject: [PATCH 1/3] lib/test_xarray: check marked iteration across multi-index entries
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 06FF640002
X-Rspam-User:
X-Stat-Signature: tucd7cp79k3j7fxmonqe15khnx7ou11c
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796261163-559984
X-HE-Meta: U2FsdGVkX1/wETCfX96mY9Ng3xndd0IaPFa5l2zlKpdyqAc3JiIdpPpIeTakCg1HVMBuOUAieWHcObaRRUf8rvLFsGKZ3HfqzyD5v30AAWhjRWAzHOJURsCegNkpRDiBWmfcG5/baTmw8sf7AKjAMMWKPMvx4RRnZESaseUGsI9bqpy8JSALjkeZtVrK5PMBn9nLsl9rYYNF8NGNrimb1eCqt0BFpOgS4o5cHS47HN0Ax3Ftnuc6r/kUSeZHD98ZC/VWXvGayRjmpeViU/Tsx9M1pYVUJheVk0J4EMmcHKkuu7GsWVqPrZydDJD+hOn8gX3qvAYd4DtQaDUzaO+xeOYEcQKqXzqXkxQuTsJmfR2uycnR0vzDoJHYo67ovB8r2V78Ue2OFpXr4nldLbFHz1SWn6zvkncaFEj5W4fIK5taH2Oiy7vT4xS8xVDzn9GVpTYljkmcUdovYxSxlnY1l5bKC0XYY//QS5uYIRy1BFVXwgHpkXTRBd8X/9t6A5Afgdvu9mhaMnkJpEEb5AO0tNTB82hM6Gn14nmYvqZVj0uDXs6sddoPIwhZb5GbnjQmI1kyeZlYZatPDmxyO8sHrrRPZfhZnBEVlsENutvKAXmLfumIBgXyf0DNUbXfjAmzSqoqx/IHZKZ7a2nywg4xJ7vFPObDM6sfisWhRhh6d4v7/HKEQGZLJuMYVBVbwYZT/eeOPa9yCOs65ldRa9al5LskdSC39DKlT6gHUKD57KFoJ6m9db0Llc+F0r8uidQibeKt9tQAGLQ9H5q1ut5g2FDg8ASIsAGpyUsiplX077LdS3u9Q6KE7YIDEIjCDoTprHMkld3OhSQl3iC6lfHtc79KtlErOuOGohF50SlFl1X9tazKImIWvj9EGpWDSTt5zoQWiQo6dtCx83k1KwQQMbRCFFjyrLS73UOZVZ+HtnYzr/B5r3kguyfdX7hs6qlj8yCQEoEqAnA56Lfqqyj
 7XZhNaEh
 rkqidrOThJzpKDCZJGr+D85Fyzc9rBPiYCTssjnFzCVLfLJItzX8HNDRTxC1ZOIDcAMavU+x60I+0uz3+sF+MulzC1QN3iSqasii7Ua28LAE1qeQezUsAuJNiFngS+YMPJafQr8oKqymzthZeuAEztkmaDRM2GGZQ9WRdGAbNRzqZVbwLEKbnIjKLzt8D2uKGGFG9PC/2R7S1qeN2cCFij6QyVX+iKFk1pTVa6gRyhacVVckiH2Vg5m4BEQiwoUdeawrdQ3RIm5Mme3PnHtxA4l750qH9UzkKM7sasxAPjCveh42hwlCNhXQcSww6Ly31KTDRohdz/Fi7xAm0LpPnlOckbTMFxOlDHHkzvbRfIeEZTaK9S6227uD6x+VqFw2/jWBCrZYI7cL36lTytKqKGaDLPFB1oV75ksVU2CBTZoPJfszlOiEHFi0wbVaoUFfP/CmUQV07AyojCyn/WywZSAC4LxKSqrH9zAxWedMZwIfOMEHkyf4JjXU6O+31MC0YJqGZZcwms1Hav9joUaHl9osNU2RsW6PpeU0PtFx47qvlMV/rPLtKn1cQMbKymU7YeM/Yn2dtVUs//O051f1P6C/ZMq8Z0J1wedvdlZ/VI3obLT3YmksuwFSR7bd2mu5bfTr1TqE4z1A6wGg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Qian Xiao <heyheyco@gmail.com>

Add Qian's test cases first. They check the index and returned entry
when a lookup starts inside a marked multi-index entry, after that
entry is split, and when the walk is paused or continued. They expose
the existing index and offset mismatch before the iterator changes.

Link: https://patch.msgid.link/20261127222110.3755894-1-heyheyco@gmail.com
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 lib/test_xarray.c |  165 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 165 insertions(+)

--- a/lib/test_xarray.c~lib-test_xarray-check-marked-iteration-across-multi-index-entries
+++ a/lib/test_xarray.c
@@ -1348,6 +1348,170 @@ out:
 #endif
 }
 
+static noinline void check_multi_find_marked_nonleaf(struct xarray *xa)
+{
+#ifdef CONFIG_XARRAY_MULTI
+	unsigned int order = XA_CHUNK_SHIFT + 1;
+	unsigned long next = 1UL << order;
+	unsigned long start = next - 1;
+	XA_STATE(xas, xa, start);
+	XA_STATE_ORDER(split, xa, 0, 0);
+	void *entry;
+	unsigned long i;
+
+	/* Multi-index entry in two slots of a non-leaf node, both marked. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+	XA_BUG_ON(xa, !xa_empty(xa));
+
+	/* Split the multi-index entry after a lookup begins inside it. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	rcu_read_unlock();
+
+	xas_split_alloc(&split, xa_mk_index(0), order, GFP_KERNEL);
+	if (xas_error(&split)) {
+		XA_BUG_ON(xa, true);
+		goto out;
+	}
+	xas_lock(&split);
+	xas_split(&split, xa_mk_index(0), order);
+	for (i = 0; i < next; i++)
+		__xa_store(xa, i, xa_mk_index(i), 0);
+	xas_unlock(&split);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/* Nothing marked past the index already walked. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_load(&xas);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	rcu_read_unlock();
+
+	xas_set(&split, 0);
+	xas_split_alloc(&split, xa_mk_index(0), order, GFP_KERNEL);
+	if (xas_error(&split)) {
+		XA_BUG_ON(xa, true);
+		goto out;
+	}
+	xas_lock(&split);
+	xas_split(&split, xa_mk_index(0), order);
+	for (i = 0; i < next; i++)
+		__xa_store(xa, i, xa_mk_index(i), 0);
+	xas_unlock(&split);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/* Pausing resumes at the next marked entry, without repeating. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	xas_pause(&xas);
+	XA_BUG_ON(xa, xas.xa_index != next);
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/*
+	 * A leaf multi-index entry.  The next step must not use a canonical
+	 * slot left behind by the first lookup.
+	 */
+	if (XA_CHUNK_SHIFT > 2) {
+		unsigned int leaf_order = 2;
+		unsigned long leaf_next = 1UL << leaf_order;
+		unsigned long leaf_start = leaf_next - 1;
+
+		xa_store_order(xa, 0, leaf_order, xa_mk_index(0), GFP_KERNEL);
+		xa_set_mark(xa, 0, XA_MARK_0);
+		XA_BUG_ON(xa, xa_store_index(xa, leaf_next, GFP_KERNEL) != NULL);
+		xa_set_mark(xa, leaf_next, XA_MARK_0);
+
+		xas_set(&xas, leaf_start);
+		rcu_read_lock();
+		entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+		XA_BUG_ON(xa, entry != xa_mk_index(0));
+		XA_BUG_ON(xa, xas.xa_index != leaf_start);
+		rcu_read_unlock();
+
+		xas_set(&split, 0);
+		xas_split_alloc(&split, xa_mk_index(0), leaf_order, GFP_KERNEL);
+		if (xas_error(&split)) {
+			XA_BUG_ON(xa, true);
+			goto out;
+		}
+		xas_lock(&split);
+		xas_split(&split, xa_mk_index(0), leaf_order);
+		for (i = 0; i < leaf_next; i++)
+			__xa_store(xa, i, xa_mk_index(i), 0);
+		xas_unlock(&split);
+
+		rcu_read_lock();
+		entry = xas_next_marked(&xas, ULONG_MAX, XA_MARK_0);
+		XA_BUG_ON(xa, entry != xa_mk_index(leaf_next));
+		XA_BUG_ON(xa, xas.xa_index != leaf_next);
+		rcu_read_unlock();
+	}
+
+out:
+	xa_destroy(xa);
+	XA_BUG_ON(xa, !xa_empty(xa));
+#endif
+}
+
 static noinline void check_find_1(struct xarray *xa)
 {
 	unsigned long i, j, k;
@@ -1472,6 +1636,7 @@ static noinline void check_find(struct x
 	check_multi_find_2(xa);
 	check_multi_find_3(xa);
 	check_multi_find_4(xa);
+	check_multi_find_marked_nonleaf(xa);
 }
 
 /* See find_swap_entry() in mm/shmem.c */
_

