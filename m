Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10E55606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=edY1XNiB
Received: by kanga.kvack.org (Postfix)
	id A19506B06B9; Fri, 18 Dec 2026 00:35:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CA026B06BA; Fri, 18 Dec 2026 00:35:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 891DD6B06BB; Fri, 18 Dec 2026 00:35:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 57B986B06B9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:35:09 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B0CF9405AC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:35:08 +0000 (UTC)
X-FDA: 85555990296.29.EACF8A5
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1C32A140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:35:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=edY1XNiB;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf09.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797572106;
	b=TyM6xp+FiLVqxd6xgKwUtdOpoQB3HLg1zZBh8n/kGDA7BEw9z8Gawmj1C3Wo8uF6/Kkklp
	NNM+X6+cpQoVJtA6wTocWIix89BJU1zJ6zQkf2FcPmr6TySwVoWQk4RTqR6LY6zspBIwsQ
	rwMHONOF1xLH3Ho2zg0qt18ITPKPPVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797572106;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
	b=XDo5gZyEdIl5CipMtMy8Wm+jMEu6bwMVcNv6SdQqUQRzBggg2kWRKbU/4FYG0z5n7aPaFp
	vI/GqrJrYRv/3xwQmUrsxog/4O9uoS3NzMtu1YM4VPH2PGQCQi6o7xSsbIyZ763NnsJQqq
	RhVGucQ6lYu3ASAX8aKe48RjOAlzq/Q=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=edY1XNiB;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf09.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797572105;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
	b=edY1XNiBROGDzyioXcCCgwSlKVCpOBisPVVdSIoMVEoIhA03Dh9061BIwdCwpFOHerfjKR
	27ZD9FQjZcj7ffzlHygTQcY11rzfLltkzw5dTUjv+Gtn1WKqm9WdgSbfVKuzO1MsJNNzlF
	3CMZR/7277zYZKara1qVuOiYfWzBuhM=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-488-8V_N9dp7NZuuy9xe0lFokA-1; Fri, 18 Dec 2026 05:35:03 +0000
X-MC-Unique: 8V_N9dp7NZuuy9xe0lFokA-1
X-Mimecast-MFC-AGG-ID: 8V_N9dp7NZuuy9xe0lFokA_1797572102
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c31c624c20so49666e87.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:35:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572102; x=1798176902;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HbtzgrQMBAv/AVuG2yMRrGxz+DQZqp74/ylzLoJn8lU=;
        b=UdwITX6mvTIiFVHGW10sxOeaiLWu4ZB8sy7FTRiy4PrPstLePh9FHuoGFAuCJWdfiX
         VfJhH4TG+lIcFJ25WYvVWeJLG9mQJALjIGT9bSZUfvWIQB7uZK+xJP5kp2SWUAQXDsWD
         3mxUyix9ApuPkniLfozK6ZADgjSq6eeSIaeBPs33w89AJbk1ptjAQ36waaMpgxMmtQFd
         TBCWW/q8LueD/rufpL55jocmhBrFnGcJ50WcF85aUjZbUV88osLT8nQevVd4k/815U6T
         eXtki58D7UQcl/t3tFGkbc3/jFJZRSAnpoGs3kus5eQLxYsy/kUY3dVooX89Z0oe0bGG
         S68Q==
X-Forwarded-Encrypted: i=1; AL+hErF/OdnbQ6H+c3SuzlWPSQox6eSx7o8CxSt1brQLFo6GlAH43Wo2XOk6fVun346jZwPiwt2gN090Eg==@kvack.org
X-Gm-Message-State: AB4q+uGDA++7oWCUrfTd6m0NIief+luyVKr5F823b2wj1dZo6M3731jF
	dokQzPUVlCbInKREdN7yFDAIEwC+cPlVsgOh963OoW6arc18mJjXjm3gDGlFgJtJ8qwoOmHyW3f
	Wod7KZww84ZqXfsSSq/zqeo7rJxUvl3GHPByKB6UY2K8vL5Ix0Kk=
X-Gm-Gg: AZFdTZdcDhIaEMv3E1gz0IfxzJLIm/kRu7xwXWRQ4gMMcormKQXmWaBLV5eiWB7dZvZ
	/yNAfEP9ZtpwOyNGk2APWmcr4XWaGcT6pMPN9uE56aP/F1k1ho8lVbz1wUgMbTWi25zofR6dyuA
	UnSR1QtEo3ASZ/JvWp9RQCAnuZiTvWbrcxro7pRbmtpHSysMfEeACuHhZmYlWbevs54fk4Np48D
	tDBVEhSDhk8EyeqRcAuzwMdKGQB6ctyV5tLOCFCxSUUJd8f/NfWvxrfrcauFZV1MfoyzH3Usr2r
	Vqsaak8JueK/ADsvomLZdVs5Nn+xaa7W+ANZy79j2klNZBwohUkqDRtojaI8fqla3VUtmPbj2z2
	FsGfFB2Um34JqIsslUzLtoyKQ0ztJTLRqhYKvjCBPKsPiIGDR9I/xdMXLkOpOY8Vm/UHL5B+Tny
	Vn5vsf67cFwXjQTQ0=
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c55ad8e6d6mr1203690e87.61.1797572102032;
        Thu, 17 Dec 2026 21:35:02 -0800 (PST)
X-Received: by 2002:a05:6512:400a:b0:5c3:384d:e2c4 with SMTP id 2adb3069b0e04-5c55ad8e6d6mr1203668e87.61.1797572101523;
        Thu, 17 Dec 2026 21:35:01 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540400246sm2202059e87.37.2026.12.17.21.35.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:35:00 -0800 (PST)
Message-ID: <92d6b7fb-2777-475d-a576-8619212d6cc8@redhat.com>
Date: Fri, 18 Dec 2026 07:34:59 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE
 invalidations
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-12-mpenttil@redhat.com>
 <sashiko-outbox-276723@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276723@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WtC6mgjG3n1qwzRdI2HZ6mx-jEKnvPh6JJlQnMVMGuc_1797572102
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1C32A140005
X-Stat-Signature: gphuurf8qtd9q58ctu6gsg3h8tt78spy
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797572105-575594
X-HE-Meta: U2FsdGVkX18/EXrfK5iItZmsMs4k6O5yCyx/JVougWhGUsr8aP+fyLweqL4NXnyUCDj3zbkLvK3DkicV9iw12zCbYEa/llBMz+kZtuqG/Hp0lulEkOLwZdR+1Fd5eZSYpPC+zMGVSs3b6YoDgTvcd2uQQwPl7argWVIMK7fwksRnkTbtrPG9+PKwpYrvkx4IZ82a31Q9AQEtdQCLOT0jXcAJmpUk0Vt8DBdqTpJEP4i7BhIH+hpWlDiT8bG5cqrCBpEzV+K7TpsHG7GgSIjNFrWnGLJCQ9EUCb0i7eEhP+JYO5F9QYrzYUfZyWDtj6cg/ahr/ocCeHlzm3A2CCnC3o1cCjOmsdSTCK6iFAiYa3MAZOSbAHQ/tXTYEijpmwpGA2y9EfBsPlqhlEm1C25793igicQQ/W1ZKmy6eGAaguYTjS+j1xaLpKrqPLA8eokQAnclXqYRSlB5guTmAVBweH4uo3uV4hvphFquU9ZvGLyBboJhNNBApfJAz6W2mfuIf8bdzgDaXz2j2+9C9Qa6E28hkr6JJ+dOLVUY3r+M1Z5gfAyWVgCQwIGRJPvXFT2TJzXzArt7WOf64pzNifuKI9Wjyg7G0JXPbERqbMP5VNeJ4Kapggu64RFKVOi97x3Dc2fl6V29/Swm2bz64aepPtahh1Xrs8e74IMDQH9rvibjw74SOoFWSp/E2x8x6rACZ4PyTlP/nNqzdTlMIpD0O481RwX1Po/FVtCh2DQh6TkTiMBf4zGlewRl9183R8PLG8s24RN5ubLDXDZedJBuS046q16ZZbTSDM6U5VWk5jdROCs+UOd76NfL3jD/gI0ve2uf22WMLWR6rpPUqIgQInT5e0gIYOsT4DOYmSrnMdiI+C+ctiBkya77wrS/9whtqDplX8fkbckQFz8BdqZp5RVCOgjSukQRp3/10mJ+6bYz3MSjz1Skbt8Hy/90ZNcM7LmSi9PJDjKDWOQ6SJn
 3eLVw0DF
 rcpDeNCluCjIAL26B9KduYOs2Hfy1zFkH2K22BFEsrLg2rdUNCctv3fpDcbUC9HAX9VOPfbIwaasFf3/1se10QSdwe0kJUvffRZtU1mn+HBw3021MigA/hYlE0z2ElxI9y3PMTMxiD5+jm/S997CbeFrySq+w7SdFHb3x+cXPr5x/5e1MNdxKYThoymzH3lUA79nl8WTSBb5CrLK0HE0hl+RME4Ln47ZtHyHNviQSAWEWkpuQf6vfpZ6j9wgt1SmYegM6gV/P5qYAblLCDmJd+7WksOqRI53JOYix6KYOG+E0RejBdoN06OIjk1tMISHa/tLsewWJ3mGUDuJvsv33M6leAyvHjU/VtjFS/VtWt6vf4Hkf3rQ6CTJnKv8N7Z562SxbQqLD7+JUAVtwEDPlbWHFRhZIoRhyQFbDwMEywpZf3zLBU6trTbz71OiT36xl/KjOYtQ7uDR3VNcN+Jymeua62RIZrn6hGkZkgdU9l4eK7645GJ6kZ2yT3erFuacr+jWdjCGWgh4Z/MR1e3LJlyfoj5lkHEOJLkolG13qbwTyRYLFC2avsZ6YxSeqf/8kovPIsreRsMCTDBCxrjXHRUlDBOlzLg8vCSnTlf+irZndHC+Tl+6DyE/Fhhp7OokN+zTzoaDMzhpAtGhs1QbLc4+lHjLEKiNfS3DacQXs9+glRMOtWM+zF6IhkRcoDm2QPW6KGunPXjzubGg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] lib/test_hmm: uninterruptible ioctl_mutex held across copies
>   and uffd
> --
> 
> commit 91351e489d4b90819a907122f344974d2d2dfbfe
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
> 
> This commit records the task running a migration in struct dmirror so
> that only that dmirror's own MMU_NOTIFY_MIGRATE invalidations are
> skipped, serializes ioctls per dmirror with a new ioctl_mutex, and maps
> the backing page for device private pages in dmirror_do_fault().
> 
>> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
>> index 545e4d39e6214..914dc212f53e2 100644
>> --- a/lib/test_hmm.c
>> +++ b/lib/test_hmm.c
> 
> [ ... ]
> 
>> @@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  	cmd.cpages = 0;
>>  	cmd.faults = 0;
>>  
>> +	mutex_lock(&dmirror->ioctl_mutex);
>>  	switch (command) {
>>  	case HMM_DMIRROR_READ:
>>  		ret = dmirror_read(dmirror, &cmd);
>> @@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
>>  		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
>>  		break;
>>  	default:
>> -		return -EINVAL;
>> +		ret = -EINVAL;
>>  	}
>> +	mutex_unlock(&dmirror->ioctl_mutex);
>>  	if (ret)
>>  		return ret;
> 
> [Severity: Medium]
> Can holding an uninterruptible dmirror->ioctl_mutex across the entire
> ioctl switch cause unkillable hangs or a deadlock?
> 
> dmirror_read_unlocked() passes a zero timeout to
> hmm_range_fault_unlocked_timeout(), which can wait indefinitely on a
> userfaultfd handler, and copy_from_user()/copy_to_user() in other ioctls
> can similarly stall on userfaultfd-backed memory.
> 
> While that thread holds dmirror->ioctl_mutex, any other thread calling an
> ioctl on the same fd blocks in uninterruptible sleep, cannot be killed,
> and can trigger hung-task warnings.  If the userfaultfd handler itself
> issues an ioctl on that fd, it deadlocks permanently.
> 
> Since only dmirror_migrate_to_device() sets dmirror->migrating, an
> exclusive mutex around the whole switch also unnecessarily serializes
> concurrent non-migrating ioctls on the same fd.  Using a killable
> rw_semaphore (write-locked only for migrations) or keeping the lock out
> of user copies and unbounded waits would avoid both issues.
> 


The mutex makes the skip safe: the invalidation of the one migrating
task is skipped without a sequence bump, so a concurrent migration
would overwrite the record, and a concurrent READ/WRITE could map a
page that is being migrated away and freed.

Waiters would still good to be killable, yes.
The migration ioctls fault with mmap_lock held and without
FAULT_FLAG_ALLOW_RETRY, so they never block on a userfaultfd handler.

A plain mutex keeps it simple; this test module doesn't need concurrent
ioctls on one fd.

Folded into patch 11:

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index c25fc6ded0c0..88fb231e41d4 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -1866,7 +1866,8 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
        cmd.cpages = 0;
        cmd.faults = 0;

-       mutex_lock(&dmirror->ioctl_mutex);
+       if (mutex_lock_killable(&dmirror->ioctl_mutex))
+               return -EINTR;
        switch (command) {
        case HMM_DMIRROR_READ:
                ret = dmirror_read(dmirror, &cmd);



