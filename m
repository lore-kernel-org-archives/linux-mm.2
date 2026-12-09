Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28B09606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eNckcKp0
Received: by kanga.kvack.org (Postfix)
	id 0C2D06B05C3; Wed,  9 Dec 2026 04:46:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 073F76B05CE; Wed,  9 Dec 2026 04:46:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA5276B05D0; Wed,  9 Dec 2026 04:46:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C3D1B6B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:46:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AADEC14035D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:46:27 +0000 (UTC)
X-FDA: 85523964414.16.2702E82
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf10.hostedemail.com (Postfix) with ESMTP id AAB87C000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:46:23 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=eNckcKp0;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809586;
	b=nJX5QfA+0p+zscI8prTTGXDcxEDRTL7YIwV9aNccaot+nHg1v9nLm9ZIjM9QnRaqGX3CWn
	Odsq/O1z1kgW//JAA7J5e0Uenza91RKhOUCuxdmalq7CG/dd4u017p4sHSXh1n2JBBmj+4
	YOiNi3mGUG+1qypGjOPv+eQ6zPkdwFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PCdQQaei+uTbRSSvyJJJE9IJbzwsaHR5bkFgMmkhr/0=;
	b=ywz+nYxAWCqepnws1ZtSqVrshvtvk+g0QjWdv0gMUvWNollROgYtXSoLBoba2CUOyNXM+f
	huE3A6blhXAV19QS/Ow0piG7LZH0XMzKvOrYh78brZXMB4q2Z+/qyCGNir6fVH1gae5Mw+
	70OAr/TPUYNXgC7AA+MpLCf015LRsx4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=eNckcKp0;
	spf=pass (imf10.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796809581; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=PCdQQaei+uTbRSSvyJJJE9IJbzwsaHR5bkFgMmkhr/0=;
	b=eNckcKp0f0p8sK0/uU3/vcTeN4CTng/OpH87lk5pIO+tkiCqM6tnn56Dsi4ECLyup7vlm/i3AHw3CpG5SVuaNabxOKMrT7WXRzW5SiSb2TeTSXMTxra1Unicg0s2CId2NoK7wv/+p1UPkymWc81h1P8VcvVktN2uRkZZLU1Qz+8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGtOXy3_1796809579;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtOXy3_1796809579 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:46:20 +0800
Message-ID: <5e167d9f-58d0-49fe-9122-a23c3b68e852@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:46:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] various fixes for shmem
To: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <130d732d-35fa-4d11-b9af-b4bb5a0964c8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3fpndxhzzkaoawt9qz7xm6sef3ksda7z
X-Rspam-User:
X-Rspamd-Queue-Id: AAB87C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796809583-949840
X-HE-Meta: U2FsdGVkX1/EFr1PzrCH0t7eEUtoUaEN61ChkEbfTcGB+8CI+azoDVNxz3y4L9n4RCg9K+qcJxc9hxJ0FvPHAOzG7Ia1yCIi6dQHDGGE4Jj8g+d7I7iorn095y/J8uj6IkHMPrTz42I8PMtuhA43owHSUPmBu2rf9tj7+e+/eIekWIt6Ypk2ooetHBDkr3xSTe2aJLy6gaRQrZPSeJ8Q5K5KfEOwiJnGyt+o4CGFwVwuK83zP8uAUr06Ksd29+5zd7q41g+JacSM523tzcDe8/mZKD5iQMgLYn0GPRnW7GkdEg4VvXHGwmhccaMyEWEKACXhdTzPEi7aaovcvu2PEOFUI8x2y+GvN7uuppq3G/Q7Tw27PFAeop73FhRhddpAUG1fJC/a5fchpujHm5Es7O5HLNpgpDsQmlQsy9zttsc294E/ennFWmNNxK97+BCeeBUOVCHu728a6xXSH1Ck+5R1WWEK/OJGEeeXox6IuVXRfTDq6pBgdVosLi7DK0OXvC4QDVRtRh9bKGazkeGam4tz7iuPPuvHPu/a84MBMKaZcaA/9o5MqxJEkrupUMP5EjQzJKItDUtIa4OnO76pF0IwdLod7I9oc92Zmo2XAGSVGQSRzYjRA9karwU8qQ7/bfXmowa7YLrSu717TXLEAGFw8E4asY704G0ii8fz1ztrryriIoGjybcexyDBeBrTWbk6vAAmdUvNK5t7FlXXM3EY2DR2lN44VMXPTCDstkmqbC8mHVW2R5+fOoX89kj2CpnnEmWFaYtkDdg73v/zFFsYWP/n7hnGHcNabVoHKZZAtW31QzYonMKOu9FI4uwy3wK3UT1GmZNw6rwKlMmxfRheOX+7q5eGZdYWZEnSEze24LklDHZEmpLJrqw2mqlWk/xzwKADAiIu+3ak5OxRifKMHe3VNJ3eCtNacOnyBHCVbXSINVwgQhs88bjDZoASVic7WrFu5ini8i+GgYX
 ca0zF0Yn
 62u9uRdgpQl06hYTzbNk5HVf/nHKZx7q3kHdpv4r599uX1TUF/qOiybWDLwsPAE7fZlcroe0YEiR3EqlaFoXsJ92Jm0z5uVTgxni+q1Fb9nnZ/xEa0qT2vlBxOjYwAvL1jIvFu2x8ZnYV0wXPUFcykK455dcNv4ySkx2ikaT4HyUwf6QEXBet96oiBLLQSqkzdG0vqb9legxbrjgZVaqPawNIifcgIlcCI/Jj8WPDkrUWRnoCkcj3qSvOOimt0IX6zdMvIRD6ydkidqZTQPvrQrbp/V/YF6CaWoaj4hP1Oqo2pL3qTqliHDiSO+PxtPKWzrLtG4EGJBZz060HDF6LRkv3u9bgl+RJ92w1ve37WYoLKiSRfrirZ38DNdx83Np/4KSe+uWuPB5wkJHRE+1ezndaDCNpaypbEBFwDJZofXX8Rqb6u2xaSEpd/rnYsgKT/Vs4jyo8a/BPr0KdsfvIi68FAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 5:39 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:10, Baolin Wang wrote:
>> These are various fixes for shmem reported by sashiko, and most are hard
>> to hit in practice, so there is no urgency. Please see the details in
>> each patch. Thanks.
>>
>> Did various shmem testing: swapin, swapout, swapin-error injection, and
>> the mm selftests. No issues found.
>>
>> Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
>> Please re-review this patch. Thanks.
>>
>> Changes from v1:
>>   - Collect reviewed tags from Nhat and Jose. Thanks.
>>   - Propagate errors from shmem_set_folio_swapin_error(), reported by
>>     sashiko.
>>   - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.
>>
>> Baolin Wang (4):
>>    mm: shmem: exclude swapin-error markers from swap usage
>>    mm: shmem: poison the full folio range on swapin error
>>    mm: shmem: retry swapin when the swap slot disappears
>>    mm: shmem: avoid NULL pointer arithmetic for casefold flag
>>
>>   mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
>>   1 file changed, 57 insertions(+), 18 deletions(-)
>>
> 
> Trying to apply this on top of core.git/shmem-7.5.misc fails.
> 
> Against which tree was this sent?

Sorry. It is based on the core.git/for-next branch. Let me rebase it 
onto core.git/shmem-7.5.misc branch and resend.

Thanks for reviewing.

