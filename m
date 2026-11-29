Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EB59606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gPeiQ3fH
Received: by kanga.kvack.org (Postfix)
	id 7D0A86B05BC; Sun, 29 Nov 2026 10:08:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75B2C6B05BD; Sun, 29 Nov 2026 10:08:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 649326B05BE; Sun, 29 Nov 2026 10:08:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4609B6B05BC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:58 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C11A3C087A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:57 +0000 (UTC)
X-FDA: 85488489114.09.792EE5D
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	by imf03.hostedemail.com (Postfix) with ESMTP id D0C662000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:55 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gPeiQ3fH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.110 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964936;
	b=IZ1FdSrnDzOHRLzzUUWylwlIYKGhd/+3t5rJbxvjYZy16Xhspycgg/1H8vvnG6JxSpX+/d
	zhPzAZXXzyIRQQxuSHTNgzCHtIsxAH4+3YIHOfCId9kDgrbVUmfz/3M3DmCoW3Yr1zIsm4
	L0mdSX7FH7w4OgF1MBo2beFsFbHCpC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964936;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DYQ7zJ50rb8VOoPYOra9GdI41CkUpWQlSUYJOOJtLao=;
	b=qi864sD83IeaKGwF0qYw2kB++XExh9IqoQD4swsAfYqiTx5PafETKSIipXmCbZNm5QGuor
	68SKu3ndk6qHgp5NjNl+Ws1jdqIKOEUfwwNNYhAhnPs6RQ1JBlOAaYhZiP7rW0LOKlbzjx
	IgcSLuz/NJTUB2YpHGVMQs9TtvqEoCA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gPeiQ3fH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.110 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+yAiuIFYVr3+0OQE+cv2N59mSojKiu1LmTrb6IwrG3Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964934; v=1; x=1796569734;
 b=gPeiQ3fHzNlqxPrS+D350UJ8So1/bPJK75JsQdNp3mMoB9Bd0tGxKwT5CGjGCAROzeBgcAId
 su/uGc2IYJzRRa3nKPYFQfJEWrfgaaCnuMVwKkQXDoyxT520miCVQk9rMJsyj0SZ08IPfe3C8ft
 EBv3ocwV8NLYhd89tIWYCWfw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 43916bfd2b28f86b;
	Sun, 29 Nov 2026 15:08:54 +0000
X-Mizu-Trace-ID: 43916bfd2b28f86b
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 08/14] mm, swap: require zswap for xswap devices
Date: Sun, 29 Nov 2026 23:07:49 +0800
Message-ID: <20261129150755.191662-9-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D0C662000C
X-Stat-Signature: xu9s8rxidkpk943dou1ze7s5p33rg7cn
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795964935-371544
X-HE-Meta: U2FsdGVkX1/WiXG89co74FRatsCIxyrz6cWa6cm/yd5eISYZQPlcM50N6O9dY4XGRgtYaZEu55wd6j7zc2N6BReSv1RzJxay0d6S3VbxWNnGl6ZM6DUHq82iGPdeE78KkEHpHquiXmZLdg+LdKyIM2DJHFR6nJdm/iEoCkKyDrwD+bYqQLu4VTLBdsTgno5NkJq4OkOuvXGE0ffrocpoqnhQcqJSm64d+14PKj9K80XB8MUf5RMxVW1n1sk0DacVPhxmYaMbK/kdnM2yK2kfy20C9+ifAkQxQMGH22NmDgKZ+AHrVEqwflvllIX6jaiVbOxzVR1gA0OkoknjO21IeAmqZaRdF927ypyck8gZXNkLoblrHyBKNRngir5MB4Z7d6DMB6If6KCKMlPPFoJKNcQH3xpLftwSbh/F2nDtcgUzKtgfaDJRgNfR/+KsEmoXklgpASz0FlKL2GanJjtV8A92lNohPh5ZQx4qz5iLhsMnvEZlcaiAQK/PQ9GmWHOWBrb6gHAKF2IcLF0OhdtWrr7nchYuyMMAW2gyyVtFJp7fvkPHIotrX7UHVpOjvgPnzvq5QfY6D0R3roloQZ8OzuiObozL+Nf+yRPu3frH+DRWmbIVj4rPK6bLCKS/v6s0/IEqYVA7ACCdbCirm7Srzrm2gHbaeO+kWtUBMcjWKuoCfqfLCUqtXq/p2ND57qe7Fvp3LH6y1wt5+0NqeBzPlety5AB1z3pjQawv0vYexaMlCMFZbcyqVzp3uJg8QVBsERDZVEFwb2AnWth3kdnhonpx4qekdhqq/B/Ek+lvz2NVuAtbDX4FnEZV9nlLGYjxjUX3o0kvcD66Jtu+INOUeY0t4+VL4amNN/h7VOP0w6oKv4Ywp4XzptM5/zk5u5uMiFr4EXu7sgr8NmjBJpxAfUiolmWy1yw11lITmLIxFFsSKibxfY9BxL39G2d1fPwTp61VU3zwK/12TeoORvj
 dDlXHikJ
 KRZDgJdfrnFGfVCu/CRjxaZe5hZ6ZHc+oeMnu35hFOe17ZnPeidD2Eyesqp4hpKrrBiB/vNTg74UhBMfDc9K7GVPtgAKNHlXPD7tZ1Nng4Y6tSxAQd+ceMxWfK5NZyOVlzXy6RnIQKVxkVYTGKU1hq1UIVAtU+/Al6Qer/iL8LlkB6ne4Jwa5RLl2175hV8Mdj8LjnYR0+T9S/6+6IxCEeW+oCm0s54HJfMFvxwjBlxns3lOOj9vHT1BDYmp50Qp95rQGaMzN54YLtVXjtYqyHJpoR94Er03jwt1os1EwM4Cwqe6EWnr1c+rlWso9f304z/0LNUl1dwMx5HZ84IMdGqWOAgtxHOcKLBFEYSJySa+QQ/owgiuTRlWYjf/cum5hReNA/a24CJXYtMs3b0yRpCBLwTZUhvW71XYNsXCWndDKJ2KKqn7M8pYW4uXWGMJU7UvOi0gxn5f6B7kNSno8I0cE+L3mgOz+KvaWtQ5/OS6SUHW2/3DFkbH4teNhQbBlc4iDLNGuWBtQYYLosisUSJZUhHWyqqmRKUUH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

xswap pages live only in zswap.  Without zswap, swapout cannot
free the page, but still takes a swap entry.  So the device consumes
swap entries without freeing memory.  Fail to create a device when
zswap is unavailable.

Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 1f319e365b68..ba899e349e99 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -4089,6 +4089,10 @@ static int xswap_create(int prio)
 	unsigned int type;
 	int error;
 
+	/* xswap has no backing store, it relies on zswap. */
+	if (!zswap_is_enabled())
+		return -EOPNOTSUPP;
+
 	mutex_lock(&xswap_ctl_lock);
 
 	spin_lock(&swap_lock);
-- 
2.54.0


