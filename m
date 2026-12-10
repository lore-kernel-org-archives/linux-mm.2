Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFE5E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6Aw+w9a
Received: by kanga.kvack.org (Postfix)
	id 114A56B05C6; Wed,  9 Dec 2026 19:19:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C59D6B05C7; Wed,  9 Dec 2026 19:19:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF6316B05C8; Wed,  9 Dec 2026 19:19:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CD4686B05C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:19:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 56E9E1205CA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:19:28 +0000 (UTC)
X-FDA: 85526164416.24.078312D
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf25.hostedemail.com (Postfix) with ESMTP id 8A65DA000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:19:26 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I6Aw+w9a;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796861966;
	b=TNapXLZmGj5JmO/aEAOMyUqHXw6gIHawS63n/Tivh5yelD0rMTnh2gKAWyNaTWkfNtTJHU
	Ns3yWC4vj2DI129xXtlFJr2H0PQLJlaeVbWwk+R2Jxy/9mzvZhtJIJS3W02aRJJcg/nSPM
	eYCyw1aRyYs2FqyKuc/jQZUbFUuG/MQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796861966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yMpE+k8bIKrEX1cqsShFrtmR9RmjHG4SfPBktOth1qI=;
	b=UCkpIPavXIqXypk5vTyOBDsy9qJ2qnzzFQvo+KPopXkk0hcNBh0JBG92lj86h39sVQvuU4
	DWYaF6mtJ9FhhFd9fjhql0zvoAoDqIv3A47GLOY4sPmLxh6+ro5PZJYL/c/yL2NSco3yK5
	rjaLaUyEj9huXdX09z9apIRxH1dwcbQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=I6Aw+w9a;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1016921a91.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861965; x=1797466765; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMpE+k8bIKrEX1cqsShFrtmR9RmjHG4SfPBktOth1qI=;
        b=I6Aw+w9a+Q4k0bfZ5uQbjRVOngIzJ8vw9BBzOO0W7C2pBlUpWkhcP0uN/1TNAW3jnY
         HzLIzatimJ+JP5lHhO3Ono+MBqTNPIFzrE2P/BYMz1+Gw+JT8p8WwwOsdWiyh1/FdX8l
         JQOoYsGbCvK4vWjVSg02Z4fARU2QGKvuAr1C3RQj8fIff3euUdCLXVNucCW+CAXcN7Ih
         Q3qRxiEYTyP6p1np6FE/hH1EGldGS9LqCv6Pu+NMS3FZjxoMQDYNYTNc947QYmE9QEAg
         CRWoSDDPTaGT01LCpSPy4tOptwM4EoqJubdTY4L1REMcZdfG0/0Od3p345xS/gbCWmYz
         E1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861965; x=1797466765;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMpE+k8bIKrEX1cqsShFrtmR9RmjHG4SfPBktOth1qI=;
        b=pgOKu1ZJdRxHhyqmG96uGw3+6BWV9LNRP7fGgSFW2V3y75Drbpi01Co16oreQ3EJPD
         ErOPdUtq6qwKwLn98vEkVAzkjLu6z68SqgabEShkQcyABM6LQCeaF2lKPC6YBx7b+tJc
         9mxz+ANptG35PzLqSl+dJGc2cJD80wr9jZGmsOnkO5yt+85JB0+Nm9q6+iQkR7rNkkr2
         yjrMQwNvhpNsS56Fu8uQSiyYbRYKWlWiDL5roh2hbFkr9uHMJRcOjxuUqIVHY/WBO+x2
         RFpAP/O5ikhNQcUPDJf9vRmTo3DBKUaSYRyLg3k2HMBZMrDCU/Aa3UaP3qv0zzD2lvuL
         V0DQ==
X-Forwarded-Encrypted: i=1; AL+hErH6FjEHW9UeYbtxGoQHG8wIb1IDt/ZsAktd9iJJGHS8xCG5jsJ8y56IgYmzOAQSxMntcluagOSihw==@kvack.org
X-Gm-Message-State: AB4q+uGrSwQ9DHQRc+eiuMp9SLrZipBkyj+eYrneTaQl26Ss9yYFGCWR
	9WQp5pbBwqDkyxF5iygNIxsMlRtET2sfi7W4pQevF1K3BeT3tlMqBfy5
X-Gm-Gg: AZFdTZcoTmvSY5jjZxBXNi2TJ3FRwfJYoKxq75YR4uFCyKo+0zPrvsH61LvQnrV2GHM
	QFwPK7qCNLNv2F/aw4kPxgCiBpKG2ngCbO2yNHqeSxLf3v62zYNkT5RgoKSEWl6b3+ahaPivYxD
	SEyK+KbYTCPSTuceQL0bBdIMd2Eofr1BKmgfEFnt/uCeN6uVSQWHGylXxYJqHbYrzYm6mXwgb3d
	RUJr3brGKfKtFT/F/rAcBvbeL9QhFEuVu2Xj9YxmSpJE+QnKXPq4YPdoj5kZ7E1BrX8a+yVh+hP
	P1x/fiCnVLCCPqsBCYlXSH1LAxLSsIJh9ys3AatC76CIAPAsKmcfWgTggyraHGUKWOQ+lD6eo4P
	Pp7IMVcH4jxVPC9bXgQ1bF8N3RDQh+P45b/FRaZD/bBNOMbNyRj3iNH2zmQHQSWJ+KjBSwHNNUm
	hVgMZdJUpUolWjHoxWAv3QAdDQUTCBShPyGTKWGpNTkMLsBMNNRQYn1RRRD6yDMvahMQdwrWu8k
	PRybPS5hISksNHs4XrLoK+ZkFdoTT6PDNBirZpxCxTms5eZ40phHQ1JmfiqksQFvGiEkk96q7IH
	/7hlWqc5Mn+/QzF0SZu077GePkMUez7S3pCdhHT+vlz8oCYHWMNUK+FeZkCpLgKs/odp0+A8CV4
	=
X-Received: by 2002:a17:90b:4d09:b0:3b5:29e:11ac with SMTP id 98e67ed59e1d1-3b86f527982mr4420374a91.37.1796861965358;
        Wed, 09 Dec 2026 16:19:25 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f80761dsm454830a91.2.2026.12.09.16.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:19:24 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jianyue Wu <wujianyue000@gmail.com>
Subject: Re: [PATCH] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Thu, 10 Dec 2026 08:19:14 +0800
Message-ID: <20261210001916.129189-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <25A1C67D-5D77-4763-ACD9-A59CD4F05FD1@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eu3b5cty8dxrwe9whd77kguj876uodn9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8A65DA000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796861966-441041
X-HE-Meta: U2FsdGVkX1/KtsPxHchFnr3knb9OoxwPUOeaC0xHO2HwpSeLDOGf9//WMVSy/iE4nNKRjkPfXuUag1kNjBistmRWYFai1b/bILbyqZahmOcP4MhvZqdHCnB7mTriRVFcG55CdCjg2z0SrvDrE8N81xiBGcA0AW02JsRl/Jr0VMssSuqcO3HNYWdn8tR/H8z6X+KMmCjaALzw0mR1ZwxXfZfFb8drUPRByxbbCJK2TSnfCE4nwo/YdWVW+8RjyVvayYLZ/KpjBdQJgZZb38R1QUm0oj7nftcGPe4BtfNfJvx+RCd2wPGcz5HW76epGQ1PW4VvgL7h3uDclmvCnGjyO1u3Ivj9E3RZy0ePQv9yIr1eXA+WTXzTs9zJr60U/HU7uCZINRQjgundXQA7ZN5r7OOxe4gD0bRPRgYwvBN60F2CBzDcV4QpKDoqQkAwOBQGu8f+MSse5gvZXJRHLxXykODsjJmEO7uvStRLX3/fi6ar8HH3tp2ZsE1BagHm7/O/B3C5zGs3vguc0uIfkzNhronkCA5dWKIvayRjpzpBjpMS4AcjGpJ9EnHqNtE2LvHmxlTDMHoNcv+Eum+NxQpp4gvReksSaBXOXQYWgF1WpDKU08rKZW9NB5bC8xbBr6U1zheuE31eHxARtZnSuHemv/4DlJxJiNKg0Gp/lJtHTgu57cyJW2j2j5ewzRkXmTVMoo2JMlhAaRIk/nMnXEEnswYEBI2Gp8Ww+aapbMSpZOz+0BocrDoYENyjQgJ0VFfAKwlMPL2zOUmh1e+pdJuR1Y+hS7weogXmgb4IYNByL5lyWJePOGqzyilki4tR3SWiwm3PJ2WKUmnPw8VkcTgz4nCCfMpiJ2vEPCYiKka18LZgfO2Ahkly32Bi8wUXp79cGybERroAuKdnOO47lhOIJa3n5rEWScF0C75O4/aInd/3q/n4IH7ogq/l1OiDtP2OQTkvngryGxwlVBtRknB
 /zYChWQC
 4C1KUEu0BElvOU9mkJD7czsjmWPRdYdaD/BXjAWj4P8HXL2wUOC6N5XPtv0pzL1SpzSqPIpweJdMHQpML4sbiM59KtjNYzAOLGbDYVt4SDbn4Ww45ooJgb1wO2V0QMdH3wZYXHgYoK3dLWm18TtL5B9t/RZ//T+OhdnKjihRl4xdkGNkgpvHrqju0DdTbkJykshANOoufAnK8RXv8TfM32AnX57MlZae1mDwy9OrQq/GYijdx1ttK9JLvU4HWkDNH/BDdUEkO4jI4E48EsSBvvHJ2Q8o6/Gp+jQfncpJNOIYUReQQqOyqeudGWwcLwoRr+fhy0bj8V9rJ5mqlhM/uori2NuhBYV9RT5HEPD7tbmg2k+Nivq9FRn0feiwtxP2x+fceyfeYX8xAwLkQcdJe7SWbVn7b4z+PsmzAW+Ggt4zIijrha05zPhcMAVps5uGMta/UMg7Q5Q242upkX6xhHbRdjIkGVcWIwJBbnmWR61Oep3lYAuLtuwXakodjVwZ8EsGxJASPsfxMp48Z8XE4wdPqagPHeiWcYArEvn7QFUWqOqfUBcCKl6TKksRJsVJnago0vCkFfzhDY/HYp6JPHZw/kBOXV/PYbl7HIZ55DYuh/f2kHwYjzILa/RSZ1VyxCF+rSlWPFryGtt/ekw3DvLoZ/HdWoiT3nJ1PdTownHEW4tvnuy+KT9vXgvawOUXBRGfSmf3uq3fMWJE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> We usually don't put this kind of info in the body text. It goes after the
> three underscores at the bottom.

Thanks, Muchun. Andrew, could you drop the "Based on akpm/mm-unstable"
line from the queued commit message? The original mail already has a
base-commit trailer after the separator.

> The comment should explain why instead of what.

The diff below explains why both paths need the flag. It applies on
top of Andrew's queued vma_test() changes.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4979,8 +4979,8 @@
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
 	/*
-	 * The reservation owner can unmap folios after vm_area_dup().
-	 * Copy the source VMA's flag while holding the file rmap lock.
+	 * The reservation owner can unmap a folio after vm_area_dup(),
+	 * leaving the new VMA without the flag that makes faults fail.
 	 */
 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
@@ -5368,7 +5368,10 @@
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
-	/* Copy the source VMA's flag even if its PTEs are empty. */
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move. Preserve SIGBUS on later faults in the destination VMA.
+	 */
 	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
 	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
 		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);

