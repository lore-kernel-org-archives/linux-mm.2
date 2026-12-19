Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C6F6606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 15:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JNQ3dtn5
Received: by kanga.kvack.org (Postfix)
	id 612CC6B00EF; Sat, 19 Dec 2026 10:37:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59CC76B05B0; Sat, 19 Dec 2026 10:37:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 464656B05B1; Sat, 19 Dec 2026 10:37:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1E43D6B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:37:13 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 77EBAC0E3C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:37:12 +0000 (UTC)
X-FDA: 85561136304.30.F72AB19
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	by imf29.hostedemail.com (Postfix) with ESMTP id 34AB7120014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:37:09 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JNQ3dtn5;
	spf=pass (imf29.hostedemail.com: domain of zenghui.yu@linux.dev designates 91.218.175.74 as permitted sender) smtp.mailfrom=zenghui.yu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797694630;
	b=iX8TTvf2O8PJL5ZsuHta7+5tygDEaPrewMEG5Wf8n9Cv/wur9cyWnf2AV1ae1pQ48QvOST
	HzQxg1iKHKJCtNSLKB/3xgronvTl3mQ+EE0GbOnDmE9KP9L/UJCAVrnEg28+OfLhKWkv5F
	nxHjnmpbQM/b1fVEMKPRl497q2bqL1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797694630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9MTPe2i9NEoVSb4/zK8Rp0wcxhCsu5sL9dKGcg52bMU=;
	b=a7MUFzHPqaPhh/6RQ1lqDAp6Eym+8lShaV6OCrjF/HeZRvZn2lFiRpe0kxdbXzKFStF/yd
	j63CgUHryoeQ/zUyRvLC2404gJUfCyhBtGHw+B+iMx14ZNkxuEU5Og8gR2jcTjyz9YuV2b
	pDgbnAckXFrxZ/HhZ+4269WwEmZJ8VQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=JNQ3dtn5;
	spf=pass (imf29.hostedemail.com: domain of zenghui.yu@linux.dev designates 91.218.175.74 as permitted sender) smtp.mailfrom=zenghui.yu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=lGqYik1/z8F/EyE/ViTsRraWRoqOzBcjk9dIYhcLCU8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797694628; v=1; x=1798299428;
 b=JNQ3dtn5E+4o6VTHlN9o97dfNk87SxYp68+UZdWxUCWv0wvoEjtnFC/+UPLAdINiVQ7/Y/cg
 I/6jJwnuE2u+iQjGpaGNVL4KgShS/h02fDTzHYSXDlx6QJ9O3fPMBnj6KSagoB1JbxpHhQ/G4sM
 8L4bGwXS+P/lN9+QMsbPolbo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ca69907cd857d9cf;
	Sat, 19 Dec 2026 15:37:08 +0000
X-Mizu-Trace-ID: ca69907cd857d9cf
X-Migadu-Flow: FLOW_OUT
Message-ID: <239f3c22-c284-4187-af23-c1f1c8676f99@linux.dev>
Date: Sat, 19 Dec 2026 23:37:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests: Add missing generated files to .gitignore
To: linux-kselftest@vger.kernel.org, shuah@kernel.org
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, surenb@google.com,
 hao.ge@linux.dev, abhishekbapat@google.com, brauner@kernel.org,
 aniketgattani@google.com, peterz@infradead.org, thehajime@gmail.com,
 Shuah Khan <skhan@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>
References: <20261108072735.36842-1-zenghui.yu@linux.dev>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261108072735.36842-1-zenghui.yu@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: uhtfwbkeyhcnn5c16spzppnkpf961pis
X-Rspam-User:
X-Rspamd-Queue-Id: 34AB7120014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797694629-400435
X-HE-Meta: U2FsdGVkX182wfb2XDh1tvqPWtA6ZaOcZFbEApUbiTJlg4nXF9ZB3bwLIpyd9omd1qQftJz4tfXu3wS8tztUAr9SBZf0xp0+ypPdmKKspYIwoWDgTdFH8bDksolENKqDg1pQ/b2lfpgOyCdM9xvkhxoAOxqP62RSOxr/dnjDCJ7q8lu4EnF0DCALe+4AaxGl51AOiVidY3SpFBURiaCjSUex9fO9qqCEM2qymrU/hv8N645dlSadDN4ciyT7wvAZQ92idVkcPF6EYXSZXEGu9XLWlhvzt3MsyJeuNSvKPzylaPjr4IWldxKDGJPPRjX0dSgr6Y1BnqqX+9mj33BE6BmCe1SNn0ZAaVl1fBLb1Vfpt/PA8spDQgBYbiw8E/TOP7Wi0AXoWEc2eeNvCzlO52NIuVPWSCB3n9c/9qVBRVOq/i6bOkDnrQD73xZW8Enr58Yu2Gf1be1Ci+lPWTZAYdWzyZD7BYzQpHbmKkXkUsUpn8nLuKN0Hs4JsHfVDhzIEEh/Kp6LMnnYtrZTjDVa49TfaSNMDIliuuyhR9WcT23fT+oUL/CpGGGGBVdTEN6/4vsk1XOpaPjLBCdwXFpgc3uJ1tI3XxUtJs+STL6FtUGsqrrueaVI/sJiqFa4pl1F3ZpC6yDaMZoSKhP7QksnzN50bc823d5lwb43irDndvaTKsnO8+FRqZU2iNnJJZrx7VXNGKdwGIWmsz1203aR03yipC4K0EtC3oABGDe7DuZ7FtnCMC6kZ6rP6rDcoCoYSdXakTjbcI9nKm6n7KbH7k8hPKcx1dqLLXAnWb6skY5mxVDaPLyamg0mOZ1N1trKSxN2fEnI/S60gddvwJmn2IdYkgxjArrGvqpbNQHKAlr4X0wv2K9YVY65hNp3K7Sl133yrT5pT7avQIdqjW1VxaPSB8fuO+tu2NVcPxeRjnzaYZrOSgGInYai7H89bbe4/iU+yQwmbD+S/k/xBLe
 X7yVqzQJ
 I3K6AeXr84/QJuUPH+FdRycbgZp97DVw35vpycF3PMIO9LYKRgIUg7ML9/pIQmqvA6sIWfN+wfG5eK/Sjh/NiTq6vRPC7B+Jh1cEp+GsyAMAyljsENVXr2wmh6VLvJ9T7/UVdY03eFSO8I58XnemIQ1EnYFP5FS6NrWXX2+m/h+3u5kSjCucI+sLDHuXhVXEACJTB5v5DyqU3vOv0xgW5GyhF+3qUFZxnAEiAyVQNdQh4a7STZfjzt+26iGxve3+9ptyd4V2dJ1IU9RC3wDU6Sn1AVCBcMHcUmuzwN1SGJiW9JvcQeqsLAjCUxdfL+W/CUvKPf1Vg109T6zYjLb7bnRmkWaWWO23LwVqmJLg97fhk+gJaV+GsK6uE3/XACIlfE8bzFtF0qb0HPat7daeQsoJuMJvyOe+x/SyWyLV6odzYyEvxMhyqwWRwSSZlP/7gPmOla8xvojZkss0LTPmGkcw1rQkeCGsggFx416eqwxmnma8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shuah,

On 11/8/26 3:27 PM, Zenghui Yu wrote:
> Add .gitignore entries for test binaries that are generated during
> a build but leave git status dirty, and add the missing .gitignore
> files for the alloc_tag and nommu directories.
> 
> Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>
> ---
> 
> These are all trivial one-liner changes, so I have folded them into a
> single patch. Please let me know if you would prefer it to be split.

Gentle ping. Could you please take a look at it when you get a chance?

Thanks,
Zenghui

>  tools/testing/selftests/alloc_tag/.gitignore  | 2 ++
>  tools/testing/selftests/coredump/.gitignore   | 2 ++
>  tools/testing/selftests/exec/.gitignore       | 4 ++++
>  tools/testing/selftests/membarrier/.gitignore | 1 +
>  tools/testing/selftests/nommu/.gitignore      | 3 +++
>  5 files changed, 12 insertions(+)
>  create mode 100644 tools/testing/selftests/alloc_tag/.gitignore
>  create mode 100644 tools/testing/selftests/nommu/.gitignore
> 
> diff --git a/tools/testing/selftests/alloc_tag/.gitignore b/tools/testing/selftests/alloc_tag/.gitignore
> new file mode 100644
> index 000000000000..30fa3b6712c0
> --- /dev/null
> +++ b/tools/testing/selftests/alloc_tag/.gitignore
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +allocinfo_ioctl_test
> diff --git a/tools/testing/selftests/coredump/.gitignore b/tools/testing/selftests/coredump/.gitignore
> index e32f6e9006f6..6a9460c4450f 100644
> --- a/tools/testing/selftests/coredump/.gitignore
> +++ b/tools/testing/selftests/coredump/.gitignore
> @@ -4,3 +4,5 @@ coredump_socket_test
>  coredump_socket_protocol_test
>  coredump_signal_test
>  coredump_worker_test
> +coredump_notify_signal_helper
> +coredump_notify_signal_test
> diff --git a/tools/testing/selftests/exec/.gitignore b/tools/testing/selftests/exec/.gitignore
> index e42ecd4c908d..d39df26e5cf9 100644
> --- a/tools/testing/selftests/exec/.gitignore
> +++ b/tools/testing/selftests/exec/.gitignore
> @@ -28,5 +28,9 @@ binfmt_transparent_interp
>  binfmt_misc_loader
>  binfmt_loader_payload
>  binfmt_loader_payload_static
> +binfmt_bind_interp
> +binfmt_misc_delim
> +binfmt_misc_disabled
> +binfmt_misc_selfpin
>  *.bpf.o
>  vmlinux.h
> diff --git a/tools/testing/selftests/membarrier/.gitignore b/tools/testing/selftests/membarrier/.gitignore
> index f2fbba178601..031920478205 100644
> --- a/tools/testing/selftests/membarrier/.gitignore
> +++ b/tools/testing/selftests/membarrier/.gitignore
> @@ -1,3 +1,4 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  membarrier_test_multi_thread
>  membarrier_test_single_thread
> +membarrier_rseq_stress
> diff --git a/tools/testing/selftests/nommu/.gitignore b/tools/testing/selftests/nommu/.gitignore
> new file mode 100644
> index 000000000000..37da7c4765cd
> --- /dev/null
> +++ b/tools/testing/selftests/nommu/.gitignore
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +nommu_mmap_test
> +nommu_mremap_test

