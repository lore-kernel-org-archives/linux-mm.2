Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68A65606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CD7vdHL8
Received: by kanga.kvack.org (Postfix)
	id 1947C6B05B3; Thu, 10 Dec 2026 22:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 143E86B05B4; Thu, 10 Dec 2026 22:00:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F26C06B05B5; Thu, 10 Dec 2026 22:00:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F0756B05B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:00:51 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 731D81C4303
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:50 +0000 (UTC)
X-FDA: 85530199860.02.3CDA4D8
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by imf04.hostedemail.com (Postfix) with ESMTP id AE4054000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CD7vdHL8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3XmcbawYKCPktvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3XmcbawYKCPktvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958048;
	b=bLvfvvsTYU5v9tIZ7cisSTBOv2IFrSGXg4oZTzL34mkaHSn16Wb6i6JZi/1r4di5Li70i6
	nJ5S0jHLNJLh85U+gtJjEugMWcMtLuCI7JsZdjZ1DmQw5RpqK7AvfBxZKv7ICv9Uto9VwL
	eAS1RIUttGrE8QYiFTedSJIY8qcZAgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=w1zbcsfWjDlAJGxqhAr30Q4k7xW+Ml62OCJmo4kLYlB0jgKrVmKh1GHYtesvSM9DFmJ3Df
	TuPTozco9apronjZK1OUx0g6eYa78sig00/TFwwVn7kknZq2pT2z6IKYVCrLEsliGkIp30
	+f1r10o8ZFlRFNjaqoATVdcHWxxfQbI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CD7vdHL8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3XmcbawYKCPktvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com designates 74.125.82.198 as permitted sender) smtp.mailfrom=3XmcbawYKCPktvsfochpphmf.dpnmjovy-nnlwbdl.psh@flex--surenb.bounces.google.com
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso1290311eec.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958047; x=1797562847; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=CD7vdHL8v2N4UrWZiTxEs8oI1ne5ohhVD0wQkL6rPwqrwrqLV0CNSJh8H/8JNuhD5n
         JKfo75wkUdCfnLtysOU9bWwwz/I23HbrxGshCv0A+H5ZLXQQE1mW8Y2j7+gFdTI1CeCE
         3gR/i0ls8j1FiKoM2LoRBdYN7JY09kzL6MtAeuJt4sLDYNQhA+UhWw5m+EN9P2TROAa1
         LP/lGab1N5AHizbdAB1f7NO/xBpAjsNp+fsY07js+OHz7mSsA9uuv7O68DruvDlvOunx
         gALrFsLR22WSOUgC2AqUse70/x5GurVR22hx01vOmlIaRzZaBTugWCZWaDfENqqZWCwn
         8uAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958047; x=1797562847;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=B0Jmq0OnXLpOarOh0jpiexN6yGLgGa6jGHdLnvvuMtrlyB3COgn7Tv0vky+AEZv3co
         klitCpxPHzbbEbTciOoagKtp/2RP59Hpu4beEpq6tXMhMaFzI/JTxLCvIYP/iMqz4BlR
         WJsr/FwnGisHdopHLwNxi4dAaOyR+t4xxWlhPs5e3rYuCZP00jXrDXA2Kc8GQs9BzjbJ
         pXeCdWRTIlxDgIdu861qjkoorS5PEDz9q3n6RWYWlm0BYz7ApybR59A6rV3TfQDAuIxU
         /f+OLSeOrAMk/FT7aChVBLpuPGXI9fR6sXeG24Yf2J9YBUHQcwifZ2MI0nyWdfzI8DnZ
         TDSQ==
X-Forwarded-Encrypted: i=1; AL+hErHK7AsArXETJK8po0wnc3KJQ8K/hHp1FAkH8RgLe8vq+fPGzXK/V0+O2BEv4V1I52oM4Vrh6F0QFg==@kvack.org
X-Gm-Message-State: AB4q+uFhOIJ0EZNgI8OMIZkfxWaMkeHi8KyRHFYSf8pZ7K+9tagyFRWI
	/2MdDMtSLrUw3ZgyNEDraSHR+EqbUAhrNrPDO27TYXepK3j/n0oDcCI3fUEKDSzfwxupMoIyPHH
	YVv+3rw==
X-Received: from dyvs17.prod.google.com ([2002:a05:693c:42d1:b0:387:46b7:3e71])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f694:b0:389:c85e:629d
 with SMTP id 5a478bee46e88-389e36829admr1144610eec.38.1796958046825; Thu, 10
 Dec 2026 19:00:46 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:39 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-2-surenb@google.com>
Subject: [PATCH v3 1/3] alloc_tag: preserve the error when reserving a module
 tag area fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: AE4054000E
X-Stat-Signature: t8rczebjogosjwf6pxrbwq35kygymhxq
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796958048-565764
X-HE-Meta: U2FsdGVkX192e3RmIM1zTCkh4oLUStVeFEKCpg5mSy1N3pIya+/1e41PyfGo/VNz56xYw6AoTuA2dOR0MU78wOEPkfLvcwQXu55Cqu/B4VyIDodAGc0LwbaQAJ98MgqKoJh0JGCpSIeADqEZjuSJz8KdWVsqmzlsXUByRGv9TBcpTHzUYZUSfbt6huBkhNGFIG7d7CE5dDMkU6VXU+/SpbNk2UAU7bjJnbatpNWWhcprgyzYUYsA2g1id6BVtpaYexhv8NtGaPhYbc1YysJWyN76tn/hFaIV7RuYoTAjJv4n83ByP+SqOj3dtYd/bdbkoD9x61xUBN81iNalpiJZWSvkZ20/y8QPQKQ0g7HfM51hFW/FL4aoomqwWTqQrhDKm954JpiMI0bqV4nns71fpb7obtfCdGgUsRw7HviWEUVvCdbKnqn99OvsECol2+QQDGcR/uCFz/j0JDxl4Ll8sbr62wiJjIoLOZuSNpkrqgbgQ3qiSfAaPbZzt5B+OZ903qubvobxpS1eGNA7d1ePq9sDtw5ImZWTAt8YSheFJCC7WiJya9UsBmNSEh43RDBbGEj++EJYyIF6rO1eKMeVPSwk7y270uEQkXQS0lPX9/WPbLkVgeaq2f3m0imAwvi0ndxvEgFe+jDsOKnWLZY+smJwPFhsIbxICaGW/JXrhJwJgROLc/eLTKqqeTDWxKnVMQpJ8jv3qnTh3k+uBrMOcqx8ZM5yv+up+nxC+57ZL3EnIruwAexmC5u2FpNs6kEpULSf7ILsWEH+ECd6pvPaxr+ChPPLhjF9LfYgT9yROhnoyqRC37E4rqYcSHpSI1EXKS+ddthArFgRhyeP3h+991HsUKxdByv4IYg5G6I3Ib4X0P2j/iScl72XeMvxIRctoE544C44lhli+NRVbLAnE3G8rU846TEV8P0dS6A905d7LBshTlApSnCB7xnNSbJVF+LWD+Ij5uARyyCgUxr
 XdrJ1mbo
 9EiUCWpJlmu3lzgh063VuqRw5N+lQ3FQU3yQ+V649Dr77BOLY6gNWKGn1AN1odtdYlhnwr+ocSaA2N6WOvjswvrWytvaXj7Q8aspTCN2RBShtjWvlFa/pdCtMMvUjD2IXUn2mI+jK1LRk7rftTN9tTwBwFie4KM0FTqAfRWJJq4LFOkCk3EjguFZ5rCJGv2k5x2fACmPF+RopHwN8iZnRiiWWkXsHkwENa0Fxi2s2MwOrKcaDZqph1Da5kEZM1bfll83nIzoQmUIj2r4qclpRmJotud1YRa7otlovUaEzyut1BI4iPJkGhqk+HSqjOfNAiBcR+U4xB0AYlKx9IAFviE7gMMbaSnPV6eXVA/nUVc56+YQC0+7MjzcTlmCq9dQy+MlI6F+iLP8MyW4ZOA5RGp6pGYa62oy7w8uhV/dPdrmoH5VTHGz8VSZTSmeycmMNS59YWETQer9yrZ2u1L0BWTlMwiMSMb13KPnZLj7KFQhD0FpfY8kg2DJMjQXa5gxZHNg4fZxsfjP6iyw8r2m3CmuHQdlkhumGOr36oyRpl3E28rD+MVt5NNUJwTKkfK8eIWap1KT37grjKnYGkIF1YmlNu8V70kAKtuTN5X8lETZv3z5S8o+YgZYQ+/4vTNLr+Zy5aReVsAwyAVTs/EZ4QYhpUgBKePCoi1Dfzwx5qkP2bZczrEvzrEMhZwfUt4g5O845jj+3gEwOGWjhbfsUtN93jvyNbl/fo+aRZGNqtWFjHjvhF9lsmo7812aUYvKfEeQJckzQAxFTjrkpxBB8FQAPJd36pJmKHtcCfxCLf88zx1IW8SvZqaWdzOADD+DwGkZS+Fj0+9joPpc27XTb0r2Y93a9JD7e/zyHZhumUNO6B3mYpc/w5rTlchXkxb0wvyWazwwAZf8TcMhQANiQfAZtALWE6UWTo9sa734enKNIamQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 18bec85b6220..b4e55bbf57f6 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
-- 
2.56.1.987.g2ec0ab4260-goog


