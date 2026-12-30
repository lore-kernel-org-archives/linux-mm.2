Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 385EA606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gaEr67OC
Received: by kanga.kvack.org (Postfix)
	id E65756B05B2; Wed, 30 Dec 2026 04:18:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3CF36B05B7; Wed, 30 Dec 2026 04:18:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2B746B05B8; Wed, 30 Dec 2026 04:18:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A88056B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:18:29 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 407A740B55
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:18:28 +0000 (UTC)
X-FDA: 85600098696.20.FF740AE
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf01.hostedemail.com (Postfix) with ESMTP id EB2014000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:18:24 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=gaEr67OC;
	spf=pass (imf01.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622305;
	b=DCERRKDdCY31+3F1dG9r4Ka+XxYG0oNHnHXWnjLtbUlMAO+7afkojgskESQIn9V1nvpvo9
	PYjrPsQYZmDqkmEHFmwKD76KkvWW4TwdFMj2KmhOcM6WTcVq68vrLKr/2gkmP/cLcCkP8f
	esNhF2TXidIzYQviPnmcMgCx7a8WWeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
	b=GrMpzK3s4lzaOwPCzuuA0zXGWIOla6hWDQuZ74zz0i4O1VNEL9W1LZlQl67WDnXr5tH57b
	8fs7QEY0c+VHsxsMCGgA0PPDuEr9sspajIxqOj8asJQ9LP8t1RgpzJVM6BIKpjAWZmUD5T
	p2ybwkry/soGyXxQG2wBhCsP6ZVr2co=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=gaEr67OC;
	spf=pass (imf01.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622304;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
	b=gaEr67OCKHkB0pyzfwGeiUxowACr8ND7WmAX5D1BYGbMbbo/kTp39dBH68Qj1zTrx5swQP
	inIvIJgdmg75Wtibgo3ARZ9MYCp05/XLd1stLCAxIyGUmt0ldI4045PmwtktmLoK9hD7c6
	ZFtmD+1yr6YW3UrIWhJwIUCMbIDrC38=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-63-Nnb4iSDUN0uQlI1_kN8ndw-1; Wed, 30 Dec 2026 09:18:18 +0000
X-MC-Unique: Nnb4iSDUN0uQlI1_kN8ndw-1
X-Mimecast-MFC-AGG-ID: Nnb4iSDUN0uQlI1_kN8ndw_1798622297
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4308729a12.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:18:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622297; x=1799227097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
        b=X4o721ehK5xISD9qZe3NJ7toCuQtLd0pZeDH7NRPFBsXQlfgrQXRZQgoQVSTd4/rge
         GXIozcsSl09x/szTXfQqP+BEc2WRPscctBeE58SCupgtEdaRTnb52fY5Ql1poTwkYqoO
         oEGxKlv4JfiMCTr7uKjZNMrziu9aVvdxooVLfWpHqNkkdfeOJ/mrV8NsUKA0Bq/IjSYr
         SLax1eJ6ehRLVmlKSchjfHp0X8PMfJMWpfbSUxWzlxj114DnD7RROcG6ZxALHvMydNFs
         BeA9qEkNmEtKTVQwKd9+8apZkpTJItLnj4b7T0aW2VBZOXEGtCWjGZR7bLtxL76OnjNY
         N9RQ==
X-Forwarded-Encrypted: i=1; AL+hErFQeFZCvFY2+BjewPva0I4/8wJbCrrjfhUQBnE//UE1HmvP/5hTsauT5VjtnfHtAZ9ZAi+a0je2/g==@kvack.org
X-Gm-Message-State: AB4q+uGI7gzXGu00q4fydfD9ttA5l4jCX1yLb+cQeUCbxlm+HpR+nTle
	hS1m4HDfL5akUyg8dNNOpFexuS5MnW73mJAbWPbdJU7gSnT8Li7FLBVI3qdHzNHjQ6mRofQPibp
	ejp+t6gR8/5ZShYvEEu8evlicCpBBu6D8mOTNYdVUr2Mr5X7E63F1
X-Gm-Gg: AZFdTZffzgekGeKaMOobm/TDZZtnYE0uhSyOJ1F/U7BzbfINyJfczqZcaPBp+BANOS2
	mLG8WL+hhSRUMLUncGT7uViek/Rhzj3/pknLQTXVodQylV9+mEhAhe3fg2QSjdQdHTbdZJ6GKqg
	RnAYgh847bRWKwfqsN+94ykLlXNOT0ouZiZB4EW1UhVxjDWKHNpkmDQQMcFrkirwldSokRh9IrS
	ndPIV+t6wAPM0Xd2QCg5VyIPiLb9A/ygE2bdTzVNgpCKvheu9XeuLjYZbuFyNoOQwMH8g0WSeh3
	DgpOwjNIJwDsiSPdcgj1wN+ZvKCe9TisAwqNMNs13I1q9VFeISONSKTgQaP6WPvmIKD48dB7bbJ
	CUpbkI27cJu7WCXvEhm6XXyp2v91RN8ncwMDBiBpGe274je5ocRyLckeX1T/zvvZEWD1PT/Y5Yn
	May7jT3wOggLlW3UYFaYpDeN+yWFC0IoQ7RmMl6ex2Wq4ElP/o3q+agSk=
X-Received: by 2002:a05:6a21:3289:b0:41c:4c3e:1132 with SMTP id adf61e73a8af0-430dd31f06amr21814361637.11.1798622296810;
        Wed, 30 Dec 2026 01:18:16 -0800 (PST)
X-Received: by 2002:a05:6a21:3289:b0:41c:4c3e:1132 with SMTP id adf61e73a8af0-430dd31f06amr21814339637.11.1798622296247;
        Wed, 30 Dec 2026 01:18:16 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm7228727a12.22.2026.12.30.01.18.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:18:15 -0800 (PST)
Message-ID: <5239eb76-1e48-4a11-bc6e-2e61c56c8de9@redhat.com>
Date: Wed, 30 Dec 2026 14:48:05 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7IYzENcRuOxt357DXGICs53o21-3OTnlFv-CRKUO6zo_1798622297
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jibsd5dscogn383a9j4f79gcem1ki5ah
X-Rspam-User:
X-Rspamd-Queue-Id: EB2014000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798622304-195684
X-HE-Meta: U2FsdGVkX1+p/hp5Fhp59fmXkCoeFJk3dBu2OcSOQTaTmdVE0hD0+7NVxKQNzl3Cj2fL6TeYG3ZU9Z6XIhubcPFTEg4FZiz6lo/KinC9lU+BmEHLFnE7XykStA+b+NuzVJiyqJTwTnt1EjexoAWinKigQGTZ2UNViyEbkm4qB3sfHbKGxDD4s/xzvjPkZBkfFWzMliD4TTjF0+AfKU1sPn1Ys1ek8kL79qwxPiksOhnlFWxjErxn8MoswLn5XFN4yF1zME3ytcZt2LIiwjluDtHNUNC9aECCsxtVpquCMBQZH03zWbMuS6uD5nyMwvOmZNjqoFEPfY33g91/cWvY88jImWbCIryhpTFGWu6jTgLYIdP/WrBzlvIDQfpw6QJhMGpEOQMnwfGx5eYEoZXybSlED8o0jtcVWzLwJRJIZVTik4VmtAgaqjOa/EC+GnGJmJ+iq3aSS6+voe1FtEqFpVuEZMRXuchADdTQXb6lV18Owfr1MHkJSoJQoimlAcUkK96OK9BIGS5qmzCvVkuKESP/GlpxNh+K62P/cASW6+//CI3MxMH7EkIRHtmrWqYR8AN9WOQoZoj1YCjdSlFkRMlREiDZJkxvvjO9X1Y0IlN5jlRsK4SNpnebLb0u8LJuDYPhwkoK3sHFxDVlMJHs3ooIHiKni9XI4oLktDa26SLh0+5bkGrH3jb2aba4KqNc6JheDSg144pHVUidvX5TnNCHTPCbJC1jiPMaDu7hjJriv0+6p8z6LqyWInQtiGH/30Lq0q6aSvFIZUmNGwwEg9kY5zAbcxjngw+2KlJ4hX7HfzZsEZd5Ysd5dLC3lfwSwWlozN/2iueS8SqOoH32SF5tyRKAahvnKfdNpj31FRF2xVpHXJha9oFjGKRVzQ5+VvjFk+6j93kwno0/ZPF176JZneKFTGJ8PX3AXAruH5N7rJ5gF4kDvIIFvFsPpLMQU4RrGQayF74/dNxRU5I
 bndUQnEj
 cAZhDkE4YZ9etQojC6vDhaUd1iHRsOuVBBRm4Ox2kSiaq315cZCcOYKD3p5PMzIodWMAXEw3HVerocPMIHX54fwFgyUwCEu49JYSNJSMrsGBHE5S5WPKWd1pp8UaGwd0kZrn0aPdssHbnaSUl5gtO6bXAlBygmyBw9b1/CtSGuikTaJHWVrpkErt87zDhr8da7IC8HxCWVPIUyvl7+0Zfk2oXHZrmCX1jE+rukG75aH/owurh5JVxAVk48glZVfoCYT2ZbIVj5FE7zee2XxuiFKnEZUAQAN2tgclK3T2aoQGRs48iiL6G5sbRmjlqUerwLuXROWv4fFvyx6KMktEqcsmCfSDbTAJVCbL8O8aQ/n42Wdfss5+hVk28rZB2hqvBjJuLkV3N7rG8UHgQLYWtfRNAcP/+UNaG3UwA86aSwr01ABmNvujTgVjMRt0HJKIDsbxPJ007iCKcI9dcGS6pM5noJ2VwVKQUU1ru9TTKAN7q4uOebtRv6rWYbLItvcqzQHtLRoPLBfWkCRNsPl9ZmzSeuu2MoXKV7gCqxxJqJVD1EItxRY6yhWQyNUtXFbIn4ZNGhtyYY803o8InHz/pylGL8ouE6Yzo61pOQ458NNoTqO8Z57gypDZGyToOubyntp4Kir5Aq11tILTcaIv/pztpLFj8Eh2PotbbT73CthFdF2L8RZ6uHtzwHh9Fs5IvomtuzMYEnVpsSWI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> Our rollout also needs to stop if a file can't be retrieved, and we want
> to track files that userspace never asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went
> unclaimed.
> 
> Add counters for the incoming sessions and files to
> /sys/kernel/liveupdate/incoming/, with a directory each for sessions and
> files, so either can grow more attributes later:
> 
>     sessions/count
>     files/count
>     files/retrieved
>     files/failed
>     files/dropped
> 
> A collector can stop the rollout on files/failed > 0, and track files
> that were dropped or are still held. The session owner already knows
> which VM or service it belongs to, so there is no need to expose session
> names.
> 
> sessions/count and files/count come from the metadata the previous
> kernel handed over. They are counted once at boot, so a collector can
> see what was handed over even if nothing ever opens /dev/liveupdate.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
>  Documentation/userspace-api/liveupdate.rst    |  7 +++
>  kernel/liveupdate/luo_file.c                  | 17 +++++-
>  kernel/liveupdate/luo_internal.h              | 19 +++++-
>  kernel/liveupdate/luo_session.c               |  8 +++
>  kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
>  6 files changed, 130 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 1e01b9daebb0..63ad884ab34f 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
>  Date:		Dec 2026
>  Contact:	liveupdate@lists.linux.dev
>  Description:
> -		Incoming Live Update Orchestrator (LUO) state.
> +		Incoming Live Update Orchestrator (LUO) state and counters.
>  		Present when live update is enabled. Each attribute is read
>  		independently.
>  Users:		system monitoring
> @@ -20,3 +20,26 @@ Description:	read only
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/sessions/count
> +What:		/sys/kernel/liveupdate/incoming/files/count
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of sessions and number of files handed over by the
> +		previous kernel, respectively, as recorded in the incoming
> +		session metadata.
> +Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/files/retrieved
> +What:		/sys/kernel/liveupdate/incoming/files/failed
> +What:		/sys/kernel/liveupdate/incoming/files/dropped
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of successful retrieves, permanent retrieve failures,
> +		and files discarded at session finish without a recorded
> +		retrieve outcome, respectively. Each file is counted at most
> +		once, when its retrieve outcome is recorded or at session
> +		finish. Lookups of unknown tokens are not counted.
> +Users:		system monitoring
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index cdd74627ab75..d9d7b5f9a39b 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -45,6 +45,13 @@ For details, see:
>  - `sd_pid_notify_with_fds(3)
>    <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
>  
> +Monitoring
> +==========
> +
> +``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
> +and file retrievals without opening ``/dev/liveupdate``.
> +See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
> +
>  See Also
>  ========
>  
> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f..5580b9295f88 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -110,6 +110,7 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> +#include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/compiler.h>
>  #include <linux/err.h>
> @@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
>  	memset(file_set_ser, 0, sizeof(*file_set_ser));
>  }
>  
> +/* Record the first retrieve result. A negative status is permanent. */
> +static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
> +{
> +	luo_file->retrieve_status = status;
> +	if (status > 0)
> +		atomic_long_inc(&luo_incoming.files.retrieved);
> +	else
> +		atomic_long_inc(&luo_incoming.files.failed);
> +}
> +
>  /**
>   * luo_retrieve_file - Restores a preserved file from a file_set by its token.
>   * @file_set: The file_set from which to retrieve the file.
> @@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  	err = luo_file->fh->ops->retrieve(&args);
>  	if (err) {
>  		/* Keep the error code for later use. */
> -		luo_file->retrieve_status = err;
> +		luo_file_set_retrieve_status(luo_file, err);
>  		return err;
>  	}
>  
> @@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  			  luo_file->file, GFP_KERNEL));
>  
>  	*filep = luo_file->file;
> -	luo_file->retrieve_status = 1;
> +	luo_file_set_retrieve_status(luo_file, 1);
>  
>  	return 0;
>  }
> @@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
>  					   struct luo_file, list);
>  
>  		luo_file_finish_one(file_set, luo_file);
> +		if (!luo_file->retrieve_status)
> +			atomic_long_inc(&luo_incoming.files.dropped);
>  
>  		if (luo_file->file) {
>  			xa_erase(&luo_preserved_files,
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 7022854febda..d25ea4be76b9 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -8,6 +8,7 @@
>  #ifndef _LINUX_LUO_INTERNAL_H
>  #define _LINUX_LUO_INTERNAL_H
>  
> +#include <linux/atomic.h>
>  #include <linux/liveupdate.h>
>  #include <linux/uaccess.h>
>  #include <linux/kho/block.h>
> @@ -92,11 +93,27 @@ enum luo_incoming_state {
>  };
>  
>  /**
> - * struct luo_incoming - Incoming session state
> + * struct luo_incoming - Incoming session state and counters
>   * @state: Deserialization state.
> + * @sessions: Session counters.
> + * @sessions.count: Sessions handed over by the previous kernel.
> + * @files: File counters.
> + * @files.count: Files in those sessions.
> + * @files.retrieved: Files retrieved.
> + * @files.failed: Permanent retrieve failures.
> + * @files.dropped: Files discarded without a retrieve outcome.
>   */
>  struct luo_incoming {
>  	enum luo_incoming_state state;
> +	struct {
> +		u64 count;
> +	} sessions;
> +	struct {
> +		u64 count;
> +		atomic_long_t retrieved;
> +		atomic_long_t failed;
> +		atomic_long_t dropped;
> +	} files;
>  };
>  
>  extern struct luo_incoming luo_incoming;
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index d4e895cdbae9..fb4fcde1d951 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
>  int __init luo_session_setup_incoming(u64 sessions_pa)
>  {
>  	struct luo_session_header *sh = &luo_session_global.incoming;
> +	struct luo_session_ser *ser;
> +	struct kho_block_set_it it;
>  	int err;
>  
>  	if (!sessions_pa)
> @@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  	if (err)
>  		return err;
>  
> +	kho_block_set_it_init(&it, &sh->block_set);
> +	while ((ser = kho_block_set_it_read_entry(&it))) {
> +		luo_incoming.sessions.count++;
> +		luo_incoming.files.count += ser->file_set_ser.count;
> +	}
> +
>  	sh->active = true;
>  	luo_incoming.state = LUO_INCOMING_PENDING;
>  	return 0;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index 87b423ac8c2b..ab3f0f84b49a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  
> +#include <linux/atomic.h>
>  #include <linux/errno.h>
>  #include <linux/init.h>
>  #include <linux/kobject.h>
> @@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
>  	.attrs	= incoming_attrs,
>  };
>  
> +static ssize_t sessions_count_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
> +}
> +static struct kobj_attribute sessions_count_attr =
> +	__ATTR(count, 0444, sessions_count_show, NULL);
> +
> +static struct attribute *incoming_sessions_attrs[] = {
> +	&sessions_count_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_sessions_group = {
> +	.name	= "sessions",
> +	.attrs	= incoming_sessions_attrs,
> +};
> +
> +static ssize_t files_count_show(struct kobject *kobj,
> +				struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
> +}
> +static struct kobj_attribute files_count_attr =
> +	__ATTR(count, 0444, files_count_show, NULL);
> +
> +#define LUO_INCOMING_FILES_COUNTER(_name)				\
> +static ssize_t files_##_name##_show(struct kobject *kobj,		\
> +				    struct kobj_attribute *attr,	\
> +				    char *buf)				\
> +{									\
> +	long val = atomic_long_read(&luo_incoming.files._name);		\
> +									\
> +	return sysfs_emit(buf, "%ld\n", val);				\
> +}									\
> +static struct kobj_attribute files_##_name##_attr =			\
> +	__ATTR(_name, 0444, files_##_name##_show, NULL)
> +
> +LUO_INCOMING_FILES_COUNTER(retrieved);
> +LUO_INCOMING_FILES_COUNTER(failed);
> +LUO_INCOMING_FILES_COUNTER(dropped);
> +
> +static struct attribute *incoming_files_attrs[] = {
> +	&files_count_attr.attr,
> +	&files_retrieved_attr.attr,
> +	&files_failed_attr.attr,
> +	&files_dropped_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_files_group = {
> +	.name	= "files",
> +	.attrs	= incoming_files_attrs,
> +};
> +
>  static const struct attribute_group *incoming_groups[] = {
>  	&incoming_group,
> +	&incoming_sessions_group,
> +	&incoming_files_group,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya


