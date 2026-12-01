Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07AAF606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEeRb6be
Received: by kanga.kvack.org (Postfix)
	id 07EC96B05B2; Tue,  1 Dec 2026 05:33:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 056376B05B3; Tue,  1 Dec 2026 05:33:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAF426B05B4; Tue,  1 Dec 2026 05:33:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B93F46B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:33:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AA6DF1C48BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:33:36 +0000 (UTC)
X-FDA: 85495052832.21.E6F0D5D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id DD69420007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:33:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GEeRb6be;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796121215;
	b=Qvj8yofbQ43DFoZTVH3CsOlkhxa29B65b9lcQLDwiagccG5W6Ug8vyVzY8IJeSG5P8paL9
	TgSLT5wuehKxaB6vIGgIygSPUr7nvyMniqZWSjU2gE9Y/WvJos2k/YNYVjlt2tGIFh3mOB
	riEoXe47lOHV4+53UfSnbLpnKPzpqCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796121215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vcvQFLp6XH/k6v3NfzAJXAAtTzocPu6qSWXjnQRL09U=;
	b=mqBAkbGClLlY3o5kugEph6UPpz3D99sDaee++6jkZYqD9CnFoqHWki9z4N+QK7WsBbT+Z2
	ybyizNTa0CaTBUco4ZjVYrmrxaW3jNOJTfgHVFOOYy4+N+Fy19o/U0y5pqnzEj/+iw51fh
	ZbmseKNinY5ATvDJ8cqM6qtR9ZzuEm0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GEeRb6be;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12BE9444BA;
	Tue,  1 Dec 2026 10:33:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522471F000C1;
	Tue,  1 Dec 2026 10:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121213;
	bh=vcvQFLp6XH/k6v3NfzAJXAAtTzocPu6qSWXjnQRL09U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GEeRb6beJpR6LXfZATqDko97ad48U1M7NSRt/c0tNAFj1mpjv4WChg9jp9xl83JK3
	 kbI8z37xpbuPnS1kfmcHqmDZYz45o+9sHBfqSFyR9gbIIPp4XlKHcjCUkdnHDRwaIr
	 CYDEV1xbJyLS3h2CzJgOrcePyxuhVN4T1TjcqJHimAWKkI5xiqMUsh8540+Cpkl+gC
	 W2uSESxQFd4slOweOQq6uYoF6v0Ir2DHhu85wTLVWMqNPRxGbHr/+xtU5seHC3exly
	 4FkaQtJXIadbS+whXYqCX+FSLOqPZRxknc0anORMouRbg0C9DhaLVHEOb3LkstirF9
	 9v0XHfd8eySDQ==
Message-ID: <c6cab555-c255-4c11-a841-8fc5458710eb@kernel.org>
Date: Tue, 1 Dec 2026 11:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: add David to top-level MM entry
To: Christian Brauner <brauner@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org
References: <20261201-work-maintainers-mm-v1-1-c54e8c59ec7d@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201-work-maintainers-mm-v1-1-c54e8c59ec7d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: DD69420007
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9yz3bfpam9tzqpqrx6idagnbgt4aenbi
X-HE-Tag: 1796121214-671242
X-HE-Meta: U2FsdGVkX194EYLx02SO6o8IrKYEPnrw7OTDbY0SkMb66frfqNl8NF65njZPy/TfjBkV/cnehTg8dTZh9d6sidkaRbLBMX08Z7Aq3NDFH6dnW60Y+SKbQz3+hvPfZXvvW9cMgRj8D86X+CrSw6T3OMFpiCwNEgdIg848K3ng5A9wjxT9kfHJ+daXcVMyw3rKTSNAbJEqvUx6czzNs7HQ9qZRb15khZEoBbZmn6BXRPU10b/X62bJw0T38K+QhFJQYbHrpcBVbF8SoHRaMeMJqTVGoyT1Yns6JO9JtPTfAAgdVOCNWAQ1KkG6iQwJnrILp/kWmK7JLshdRtrCiB1oVvqRkZ0sLcEUEuhkhF7W0GrOSDLW6Yo1CGLmjdn9/8hQtDhueIXTs0lNOhaf20F0ysoqpV+QNrgsRuYmt6eFZcF3lFqlNen1UcrID2SY9VsHvs+MoD+W+9nNDbOB7Tk5d4QvAmOOeDJS44i56/IzxXWFibFSWvtDyzCQ/LDTnc6FxC9RlAfJBY9FLgFvGornVIqlj0qpThLaBxPDR0h5NFUJsIhr3fYValVIABDiOygGhoWC0AlkttRBTvMkwGG+lVr2yfdocbRAn730P9lajAWgPiatUkxPKX/LWov0+EBc3EvDTehTP4L9CDtKMkp6s4nAlZiOCnX1A8tTqGJwamFsZIsupQXfaHOV6sHZ6QT2VoQF1Z4VSlv1WbjG+XYBNX0wdYkBG9wcCn5P02QCL3TNbQR15VBCv8XGykPk+0riKXE2E8kD5S3JMQwfPMCcXveAPEosNtC9q7boHIkuHLeyaQlpjYWf5vz9NRpGr5DCXfpuBK6L2++ehxKs54++AUSYeUv32HLnbFB8mVLetcMGzAFecOeWgfgzWHJdGwfOeW8vpvooVfrO5HmxKKo8kX0ALld0tVN/6TrQqyeAeAO6QPsF0xLoP4WWDnoNTNm2MjS/JIYWfMztjzFh839
 c/HIYHVi
 FOd6eTBfjhR1JkI2muBFVXDIQK9JrHgXRohPlFl5I7TmW2zLItxig6nzaUJKPfiJtstpWrq0HGjurep/TAZ9gXNcrLfdpvZJPvC6bhpSC8SCwNkXRD4WyMlMDGho1YOXYL+Ea1ch+1IoeQqFthznspL9dLRb92jO96nRRSUuhypsx/L5dVaoHWPnxI79yOhERMHyL7qmRWo5wap5peaqnyZlsGcNM4ujEXI5cAHYYoI+6JbMEPM/RTt2AT7ATMFiJmFcp4t2G3UKkS7+UOmJGDkZHcXVW74XP94m+GgGtgaVE2PEcLdxtPmVECj2PrILCEK+MJlm8enT2AOqRo+UwC0tvhaRS/E9FIwPb8W8nsJmxVq2jmi3Ppu+5f5PxHWqEL6Rcuzw2xg8hn5ecnyMcgFxhs8qfYT5ofBhd4apbWA28WnwD9Opv9U0jr0x2kpYuZr7HpQQ1nrOjTSr1kBeCpRu92zFbqN2e1L6YjkDbAHuJ2YR2ShpwXqsaUySWvvIdFZHrWlAPFy+833yq+1oYWp1vUAqa7F7tjLIX3Y71s6aRqW+96cu3Ik4+EhGgLPJpUPT2d++re9KGpo3DChqwMigEDyKj+Rws0ZQsgSz+x0Pc0FXVO2Be0ILDPejhRed6uV6FsFHLs6cHhKhRpH7+6Y6195z1LyJ/gzEDAtZEh+gOaZoeYlx2WwunIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:42, Christian Brauner wrote:
> I'm not sure but it seems to me that David is missing from the actual
> overall MEMORY MANAGEMENT entry? And his tree as well? I realized this
> trying to figure out why my Cc list keeps not adding him. So let's just
> add him to the actual entry.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  MAINTAINERS | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 44540a1eb2b80..4bf86d15141d0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17464,11 +17464,13 @@ F:	drivers/devfreq/tegra30-devfreq.c
>  
>  MEMORY MANAGEMENT
>  M:	Andrew Morton <akpm@linux-foundation.org>
> +M:	David Hildenbrand <david@kernel.org>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  W:	http://www.linux-mm.org
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>  T:	quilt git://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
>  F:	mm/
>  F:	tools/mm/

Thanks Christian for your trust :)

The problem with this entry is that it will effectively CC me on anything in MM,
most of which should be handled by other MM component maintainers (mglru, slab,
vmalloc, memcg, ...). A lot of noise in my inbox.

So if anybody deliberately CCes me on some of that stuff to get my opinion, it
might just get lost in the flood of patches I would tend to ignore.

I guess there would be ways to battle that with some server-side filtering ...

What we would want instead is some way to CC the right people to get overall MM
input.

Traditionally people just CC linux-mm@kvack.org and Andrew. No idea how we could
make people CC the right people for such stuff, but not for each and every small
change to some MM component.

Maybe there would be a way to model this as "If it's MM related, and it doesn't
fall into one of the other MM components, CC these people."

For CCes from other subsystems that don't touch any MM files, that would just
naturally go to the right people.

-- 
Cheers,

David

