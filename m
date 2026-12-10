Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F535606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YudZ/cvz
Received: by kanga.kvack.org (Postfix)
	id 8937D6B07B4; Thu, 10 Dec 2026 06:54:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86B2B6B07B5; Thu, 10 Dec 2026 06:54:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 780E26B07B6; Thu, 10 Dec 2026 06:54:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 50F346B07B4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:54:31 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C945EA070A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:54:30 +0000 (UTC)
X-FDA: 85527915900.30.DFB6FFE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1751040010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:54:28 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YudZ/cvz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903669;
	b=fCrC+aCf476opshvBcVggypvofXAhiYKNc+LJgUQ8ffA/A8yS1QC98VX2tLSp+zftHrtTO
	gqns0wexlC3XkUd2FX58g0RQOvWuyI9DVmCBnLgTumyRbnxtFi1bBQ1oqgqr0pEV4SKCCP
	9zeHH6dxFZ28FM/aS1bnJ6wXuhTcokA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o2tBm3iq3sL4//Hu9zpiS/SUL4oOGj/3XtjlX739DnU=;
	b=NrFYelsljaT0BYKAbRcxDYkzV9KEwA995N96YP6XYw+294rgnsdMmkg7LloWNoQCa4Au4G
	UjPSZjqiyP9ROoYqsJYhpsgiLGwH+8R8uC+4qqc7HqzPJcp2B8KNTsqIB//lY4jNN8FWMr
	t/MKF5Q8NgL83CFhdHbG7NnlGV73buo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YudZ/cvz";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D30D618F3;
	Thu, 10 Dec 2026 11:54:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8799F1F0092B;
	Thu, 10 Dec 2026 11:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903668;
	bh=o2tBm3iq3sL4//Hu9zpiS/SUL4oOGj/3XtjlX739DnU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YudZ/cvzECQrI3NKQkF2GpOpRuhCCZQZSAkg5yN3m4JvUMX+FCj/9i2ysC3I58GuX
	 6I0nN8mKHDvRx7rwA1VRszxH5+g/hsVQ4DsiP4UyWrWHz5+FEkFtu1syn+qfcgbSvU
	 ufRpSxvZ8vSskRU9IrSjraWIafTX4x9HzWBoTMov8MrIUDpE4Qb6juMND9bIGgKmdC
	 mSHJiJ0GtEFStKPKk/3AZMRV3sdqb8AZQDBf8XuMcUrylsGUx/bbGNLNOZCRXYL3hE
	 0Dzfn4+L1KpmX7ahYdxQFU7ayTXiDtiiYsgyy6djDMoOvVd2mO+Ll+ghYP/8gawEZv
	 Q44HKAC2O17bA==
Message-ID: <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
Date: Thu, 10 Dec 2026 12:54:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
To: Chris Mason <mason@kernel.org>, akpm@linux-foundation.org,
 ljs@kernel.org, linux-mm@kvack.org
Cc: liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 surenb@google.com, mhocko@suse.com, jannh@google.com, pfalcato@suse.de,
 shakeel.butt@linux.dev, oleg@redhat.com, kees@kernel.org,
 peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209214808.21440-1-mason@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ja8p68pmsqnu3dyw98xwm3b5aiewnppb
X-Rspamd-Queue-Id: 1751040010
X-HE-Tag: 1796903668-646778
X-HE-Meta: U2FsdGVkX18zADgUYkFEMTgbMJLc2aALkZnH76jwpa5+3e9Gj7Yd7JKT/ooCl8Y71ogYh7kqk1zQ97jy9QA0IzLONEHHjmRiM3JfkYZkpptxSwWfoO5MbKNgmTSec/eYYcsHL7HGXpOGQktfXK+OeALJ3hshqtXCP2kC+/yj0fkTFpi9SvEV69VHne1YOFGR7rQvq/mqWDq1CSX4DaX59XPiTIchns+JkCxTJ1CfRVnwsQwu+1REy3M+Gs36WQI3W44U2Ijrz8avQ6o7ZpNjK5AGoKswkcTgRHY/PoztzdPxFiPfD+gmv31uAeXmBL3hhFNVOGtEQ8tE0A5csy6ZrlJkgj1eHCNnPQ/oPHpdboBBXCnUgSenfia9rRAGoWyeo/riBiwUBsFOLmSDnmCFj/OgTjMIJRmujAlOyn3oRSgswaB1DNSeBEND36HOQ1SAG1/YUHwxsxDIysFlbq6PoN/BwZ/pBLTJ6Jk+o1+aO1MggfJwucXims03Z27LqF6jdWFKUyemUjU+OHWvS5aDCdTO95rVvpPr4KF1aVg2gwDHIe/jtlpdKPGRPkowqiQIOI5xSuaJlHDQkgfsGI1kM2EsO0svpnge4gNP4VT5fPvLib4FP0je78KOCMlmEI07cb4zzMMoX4uJf7Z9KQ5FrJNYNpXNF6PV+SCjUL8WthnOYt4VjyfQ2VfUEDfoDdvckFGFCWUz0W7KX+bIcm79AAfSDAS2EGhuU0kfuOeSnKk7J2jETOfdGaKhluBTRw9JmgtmBAWl+EvC3XjicOfgnGn5UZ2ReqcPjss6RtEtzHLMwkQsobhPYA1NIHuC1y+RnpgpyPlQoBHzYCS/LtJ99cNuyyk1je6Z8aehj2aZXbsEvpth4LwC7paJWfFbYMkxdWK8+DXmlmoLFVeWJNjEN9zX1DTlmutXXx9ApmT+XIXXt1WdXHxbm5irJ/m7+eC8POW9g/JnUK3LSSSXE0G
 Y//Qxa3m
 jGh9vWTk4YfvG86IShPCSrikOy2jE0QvzsSbfACz3QVlXkeGwjhGgi8TfJ/xfRt+M7MsAUjwbUpOi943FEwT9pq+OrgcopRz2XuUB75gVkZiDynD7i8JjIih4ow8RYomQumYkJGYkfkCu23byLSIaIT5XJI4pC3KveTD8KDp+9p9mq1mrqg7uUZEnL/JBi25yJM7ILUVsRYpxuwvUhiDOQE2/hpPh7qD8o3i+4j1m6TDbzO1U+6HIgJmQY5iMFXj7KtPD2moukQXSzamo32/8LFNZLmMQe8fNg0co3WGZxcI5RUJoz9jKJR+NRTYrhyQBr14puLDnbfiheLj+E7aD2S7EozCdpvUef4vHSddWMAs/CYytcTtbwxAAjbYlM+d4R+xs51eadi1Zyp3apHq5J7FEdu2D28hvbmumXPPifsOgbacdqc1XuP9sY6BCVjvNjNGcIFW6DhUS+sddBYQ0bLKtUSXxysQLryOX/CPNhPppfg+ocQvdsKgDMYi//irlpXjmviIUQFdU/nAtaXmKM30GPhMRKl4va+tV5s/eHUfTJpo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 23:00, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.

Yeah, requires a bit of work and quite some memory but this should be possible.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

We should definitely CC stable.

There are some smaller contextual things due to

commit 44926897b6c21a5fc2ab034bf0b72d358309655c
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Date:   Tue Nov 24 12:26:19 2026 +0000

    mm/vma: drop mm asynchronously in vma_start_read()


Which makes this easier to go through Andrew trees. Or I Andrew defers Lorenzo's
patch to the second week in the merge window.

@Andrew, just let me know.

-- 
Cheers,

David

