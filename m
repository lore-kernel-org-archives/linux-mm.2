Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3BCB606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=LG2NJTkG
Received: by kanga.kvack.org (Postfix)
	id 936246B05B2; Wed,  9 Dec 2026 08:38:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E7C86B05B4; Wed,  9 Dec 2026 08:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FCE76B05B6; Wed,  9 Dec 2026 08:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5E6F36B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:38:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 54D671203AF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:38:29 +0000 (UTC)
X-FDA: 85524549138.28.41CE246
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by imf17.hostedemail.com (Postfix) with SMTP id D561840014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=baidu.com header.s=selector1 header.b=LG2NJTkG;
	dmarc=pass (policy=quarantine) header.from=baidu.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=md17972D7CCB=zhangyili01@baidu.com" designates 180.76.5.236 as permitted sender) smtp.mailfrom="prvs=md17972D7CCB=zhangyili01@baidu.com"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796823507;
	b=KrjmBH2OI8Lddq17D/CNVsAQIxlOU7sOCrWJG2IWURmrOUh1SQZ/FupmfhKwxYBRq9ThtU
	TO9N1dUndo2iEMB+E0jC/kO6iKF6GxNCGQJY3g3l2kKR0QZTgUFXCfQVUWwia+u4BgT105
	OB+0aNF//L2AKiGSSPBkFwW0ncgQHEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796823507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h2oHu73WOJEjTC6DzFy7yNF6LiTMEFVGyoFNTf6wN+s=;
	b=3q+0p+odemO+C7CjITePWovHEcgbQ8HRkxP8ZunEtMRTUJCjGGvB1QdKLUuoVtudm190b9
	6p6DDyoInq4SjyqJz3ZNuTaLA/Jd4WtZcDUJzykKTTwuR/7kWSqGToYCoTMmqDlW0X9C9o
	/ruXn6bcCZdvIGSCL6ioTPZ6fpaBSh0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=baidu.com header.s=selector1 header.b=LG2NJTkG;
	dmarc=pass (policy=quarantine) header.from=baidu.com;
	spf=pass (imf17.hostedemail.com: domain of "prvs=md17972D7CCB=zhangyili01@baidu.com" designates 180.76.5.236 as permitted sender) smtp.mailfrom="prvs=md17972D7CCB=zhangyili01@baidu.com"
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <david@kernel.org>
CC: <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <muchun.song@linux.dev>, <osalvador@suse.de>,
	<zhangyili01@baidu.com>
Subject: Re: [PATCH] hugetlbfs: fix symlink creation always failing with -EINVAL
Date: Wed, 9 Dec 2026 21:38:08 +0800
Message-ID: <20261209133808.19727-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
References: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796823498;
	bh=h2oHu73WOJEjTC6DzFy7yNF6LiTMEFVGyoFNTf6wN+s=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=LG2NJTkGP8YItBveifESAiJ8IF8FMKjzBac8IwQvDEuVe2dd2vVx3+t2BPVx7IpQt
	 wrnVLIGhdgJTiy5pmIeiPBBGp5AcUDFBJYkzP1iZAC+rMhNmSY38UE+jANoB8kL3+c
	 k9AzOMK/4mkBu4QsmFQz/GEPog+NdKypncKDHwrYQpfMMuoPTl6We48Y/Q4Cs8pIiB
	 VnoPOfxnYDhcmxz9rbSslQoStI0N4UCn/8XBHCvK1NsTT1RSE/0sbOy0R2hGVV1Tet
	 dtFbpY8uWZihtZetqFrTFXcFFKHRlm8dvgKtasRYJTlSRjUfzBkvQ4krOXPltggIYr
	 TXAebF3EKboUw==
X-Rspamd-Queue-Id: D561840014
X-Stat-Signature: rpqyu56fxn3ofmf515r1a9wbrmpwdqbq
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796823501-722998
X-HE-Meta: U2FsdGVkX19mqEU/fxUbFRoU4XrwRlrnUGOLX+Qnd1urAlkPULhZQZVIFzOl6c4GiEQ3ZXF+BEgRtqC/wwZBJb3fBloaI07vEGSmnddLIybw3w28ZmCYWnJufVcw344w3KY/4hu0FXQMbZJvg8zc/1o9EHX4nk2UVHg7ah1VIAM2WY8yV2e8Wk0pELLHMxqQwis6kkMebL80U5tHl4wUo+xwP3QPahfF4N43Ox05YutbEZTn9SXk/7qhJm0TfYDC+x0cANOhjawZHQgpWaBOtfWV3/DHxkREUQbz3Adv3squfxRh/DRImgmTKnJPBePyn0PHbY0LRNKmU1GVIiH15OOWKqvYxU5ndWX1m/n01d/OLIIQ2LTMdHU2HvY2b4zRCgPdL5peFI8lcd6iqYxU72cIh0p1NqeR8pR0AVDKaQrR3/K+y9NjmTy9Urg2diJ2Kv1kq4UwhIBdSRQ7JsuHeUP1vs9Jtk+ZLGvHkEMCpC9w/JxRQIiRtnUHgLiuP4DAwOlbR1k2CT2aYGT5wP4pj7uW+IVEdjQQ4yhJVpP8g5QhgSEavsJmTSEZjrSvA944ehWvVnU4IOAGcGEXWNaG3hCxuTkA1npjDk+8eNu+XX3Y6qOpQwlIe0lbOv/TZ4IaCDFen4J7d0xHbtRkEqDx8aU0A7o1wtjdci7l1cIKMrCRIDd/akg7efoSRnrUj9K41IQZEumaBuIg61StSQhhlySCHKDZoBlKq3m3uz5ByQ6jYLUtS9kJ2698cDPywi7AyG6Z9w/Tz7akZA92e/dSwvGB4K1cJDX+tbGtrSti2DbSB6FCzH8qTto6cZ9bL5HQ5DoE2LZ0ljGVwJdXRrSsfzbzkY1E9RqboFAk6z8pS37sxC47D8hhBkzKssxh4N0MrECzpbq5HOs9n5km5tdhCG4LW4i/MxY7kyncJCUUaaoH4/b3DgIgFJCcGmxfIIHsUJSOhkMElwUgdLyXuM6
 vFvb0a+x
 5RSFUJb7UTsxmuilX6ummgzqprTOEMNVq3AvP5TKQLvCSSCNVbF/kbUjYcVr2zC/aqPPyIBghNzX59IyaiFa5F1vm32tRTDWO3MNFtDQRqgbRtDbQyWo+xHO/lSVcUqaBLnWDyQJt4IL85tTq21ySVB2Mi2lCxUAWjDsK6rWYbnxmwGV305pfRxA67FNHqpz0geuWR+xVVOC4ZwhtX9UGxZ3bcdJI7LLijZUzotJ7WmGwFCSMkuZRJ0mnGHoCQwjRgIEcch9lM681gA8bRAHdY57lD2eh0k6Zi6AvjgakMwRHnrAyS+LMg3lBO/VfT4toYGw2fx7j5luLEr84BLzQLDlp8/682DEfappGABSpSNiSFu6OPbKPYv9Ec6IVHNycYf0KHjp3w5bm0oEXOyx6hs1TyZlnVrYUilkg9Lphnq0+yPqqnh+LtXTBuw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 10:16, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:22, Yili Zhang wrote:
> > hugetlbfs_symlink() stores the target through page_symlink(), which
> > calls a_ops->write_begin().  hugetlbfs has no write path, so its
> > write_begin() returns -EINVAL unconditionally, and symlink(2) on
> > hugetlbfs has never worked.
> 
> Why do we care?
> 
> -- 
> Cheers,
> 
> David

Hi David:

I found this while reading the hugetlbfs code, there is no real
workload behind it.

I think it's worth fixing for three reasons:

1. The -EINVAL doesn't fit. The target is valid, and EINVAL is not an
   error that POSIX defines for symlink(), so userspace gets a
   misleading reason for the failure.

2. hugetlbfs_symlink() allocates a resv_map in hugetlbfs_get_inode(),
   and then frees it in hugetlbfs_evict_inode() after page_symlink()
   fails. A symlink never has any huge pages, it doesn't need a
   resv_map at all.

3. For consistency. hugetlbfs is a memory filesystem like ramfs and
   tmpfs, and its directory operations are mostly the same, so symlink
   should behave the same way too.

If people think this doesn't need fixing, that's fine with me too.
If the dead code path is the concern, dropping .symlink entirely would
be an simpler change; the VFS would then return -EPERM.

Thanks,
Yili


