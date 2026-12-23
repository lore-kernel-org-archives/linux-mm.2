Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A742A606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 19:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OmV7JF/R
Received: by kanga.kvack.org (Postfix)
	id 076AE6B05B2; Wed, 23 Dec 2026 14:14:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 027476B05B3; Wed, 23 Dec 2026 14:14:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E31546B05B4; Wed, 23 Dec 2026 14:14:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AD0FE6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:14:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 15751120890
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:10 +0000 (UTC)
X-FDA: 85576198260.15.779EEDB
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by imf19.hostedemail.com (Postfix) with ESMTP id 5B6171A0004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 19:14:08 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="OmV7JF/R";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3fh0sawkKCMk4t2vw9p2vv33v0t.r310x29C-11zAprz.36v@flex--penghuang.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3fh0sawkKCMk4t2vw9p2vv33v0t.r310x29C-11zAprz.36v@flex--penghuang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798053248;
	b=yN8unbkucWW4bqmXBQlPX71x6OjPyDWm5509ZDg6hk+2x6g3OYiyvI5bUc6slCQLPulU9l
	gO304HZ/spryhTVVbUcEtqXpWnc+sGFnGknfyLT/tPyymr+kKl+GIxCUM0zWmF1vukiNp2
	5I6RwiprwRUaIW/322wQhbWgXQDZqeA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798053248;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
	b=V4I17MBm1+JtZR8nn+3NfpXuCce0upvzYTh9/T3yq8Ck13y+wgDx10k/DXx+XrMhLrZbyb
	4cLwo0VMT3ooETNxjlFj0H+kTJ96up7XuN2JqsveWxIGKhnt7T20eCmJQTGaGIJD2V8fO9
	ytzzkcI2udlwi6BOoYX9sboAujE28yg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="OmV7JF/R";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3fh0sawkKCMk4t2vw9p2vv33v0t.r310x29C-11zAprz.36v@flex--penghuang.bounces.google.com designates 74.125.82.71 as permitted sender) smtp.mailfrom=3fh0sawkKCMk4t2vw9p2vv33v0t.r310x29C-11zAprz.36v@flex--penghuang.bounces.google.com
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso2608416c88.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798053247; x=1798658047; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=OmV7JF/RNQMW93WLaTNaiiDtFLECfwNFzt3Qof2RdR3n5taUggP12jFmRz3YrdDmc8
         cMuMdUxDx9zWMOtZexTXUowPlo3ipMjhQqptXbTWAAy9hTZotzOaxTkbxXNgJOUc/Z0F
         r5ETWJXiUWrAth9iqc75G/WQuV7mfyqXK2A5LoGKqt/DYUMzP1cVcuIP1qRHeRqoTTjL
         bWASDR+evlx1q//FkcD3e64//tdjJ3QH0CEaAB0ISipN2JWYtcXuline8BMissD2iPp3
         Blhujq7HKMxaR/tFGjYCxEp/ucfcSmHMXjmgv3sWtCMfsLW9GKO35P0L5hzYm66UYGIV
         NY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053247; x=1798658047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6nDg3Sx4uW5adRiB3NRPVBtiJPXApA7OrlTaYJlVJuc=;
        b=ZnEApUvzDJ3/F/ZkFmvpsLt8yRWGsmVLQ4sFSLI6jjEhjwKS1w0K0w1j7zR3ovFz0C
         np9ybxqe4vyklPN+8nUlcD2UeF+16tdLVhuz0Zcnu3Ts56Sto2ssT8ewaNpWYTxVOErd
         pSm01JsB4mDG86qRP5vWDkHzOIHmo6evxGqN62yjKtI6x38DI4fVQ/wLjcA6GOh9g32o
         1sKL/UFm4rjRXnEWJFd0nLgEjAiK6E8tX3WLnWBl5X9SCOfFuWXdcNqN3GY5cc5gPNMW
         BA1DIDyuc2Grz+a50PlIqx8jqRYQDQlcq/RQhFy8rgOvG+wDwW2kKF+r7HLdy0nchXzX
         iRnw==
X-Forwarded-Encrypted: i=1; AL+hErHQEoDp5zTkNxpp1KSmBy02657DC4jwUj8M4T8F2lAIETL7CBHHsFJoCWW6sFu4C6bczz49K2uLXw==@kvack.org
X-Gm-Message-State: AB4q+uF7p36djuc+6rsiS5uiH0R4TBqnCZ+6+BJJiym95C++mI1cemIJ
	Y4Z0MgO2jEyA0xlR07ztslpodLPa3SZFPGWNWMqm518KWsAOcbM6ScyRj3/88XKmFjA2JdfgGh6
	/jPlEdHtMwXkG9rY6lQ==
X-Received: from dlbrx13.prod.google.com ([2002:a05:7022:170d:b0:1ca:c211:84d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9d:20b0:1b9:6f55:96e with SMTP id a92af1059eb24-1c9ba35357amr6052093c88.27.1798053246822;
 Wed, 23 Dec 2026 11:14:06 -0800 (PST)
Date: Wed, 23 Dec 2026 11:14:06 -0800
In-Reply-To: <20261222214859.7d05a476@pumpkin>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-2-penghuang@google.com> <20261222214859.7d05a476@pumpkin>
Message-ID: <20261223191406.518457-3-penghuang@google.com>
Subject: Re: [RFC PATCH v3 1/6] locking/rwsem: Track held rwsems per task
From: Peng Huang <penghuang@google.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Peng Huang <penghuang@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, linux-doc@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: b5uk9zwntgyxeg9c4fgjc3jk1dgoafo1
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5B6171A0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1798053248-387233
X-HE-Meta: U2FsdGVkX1/0enJ7kM5crBcPGSRg+j4UG23jjH6z/wU6PvUEHpHGmxjrJvSoO4QFGqSUfzib5z3tFzp96X0OB209THrs1nmlJNSzpB01iGbPfFE954+HlnXqARCKmZa59wgWOdKAIx/Jg7vc85ll7Ugwz4cg4SbFPWC6+YbK3k7P4GVqEvWjik0VvVmdw9KflAW/g2EvaDxhHCLyvCkBdUoA0aDYiim3DXxjwmpaE8q1OHFktmM7jIPJddquZwFTlOqewxJGUHnNFd7ufYTNy1H8tSRH0wIaqetDB6cx2wkqV4wTSWmM0McoBrPxViIwkvmyzabROUWzUsK8eO0ocPvoehdhNd0/Ie6GVVr1nCIteM+AsLh5BJciHJ2KGAnVKxOV4OUNxb2f27medfCKMGJfh9YUFyyWkw39W3stEsJ2X9eYKGeJvkVZUx4lsKH/DCyItL4hR0TMwkK1LJT1LFW03Viu8WHjyNq43vYLtKShmDtyxpEvHK3NcfPNr1DhcWILHMhA8r5hBx+a1fksv5QkuVO5ig0g1gjSMppe4aKSAdl88MFXb9IUbhTex6yZtWPPmfhqcYUiBrWGSGQGS2/D/+lFFz5KRy3/ot+Z/X8gULWA0Gag/vLumr//roYURUO6iLauixYXd7wqd4DsZ/uEWGrnJmg8Hrqi9UewlNl9qGnQzDxVQsycy2YEuoqnfM2iXb6w6DgNO54YaSIMCmU1k9baUV3V5i7KXIKCnuHfQmZaw2mPYE/QOMzDiYMK/HFWCJF/CRsm3IkqNVUEFOQnvDDjQq1Vk8tj97sVWo6KSygDhCtkfEP6OKpuNJO2zaPTDlYS0zcHgCSI4pj3M+QbXTjWdGpbhLm2LGAVkZr53/ch9Ku0Aips4ZStT+L1qTuadzxxkqdYX+2B8saTv5WbeVmWHejTT43CayJClyc7P86gcIjSy7E/f5WNS6xXDSW4Fblm875ocs66VsY
 eU5Fc8vF
 DvcwylqQOfDpVl2vRAehR5lH15pOXtplteOj3M9d38N7AzMxjHy7BssuF6XOWW8vtNDyfvHKr01FVR7DIdOhnP8RM0070Pj4yW8Iks14VmUg62OPKirJ10xgSwe4E3uUo26VzWPGqkg3ypUrBSNSHDH6N52zptKIcx7B1/2UPjmGXQryl0+ii0KT4a7Dzyw3pEZywUpjYhgGKzW+JJDepoHFDWWplINe6B+dwe9Jf31ikzfTHkvfZsoU5r8n+CGcjcO5CjAfZUhh+W8AHfHcuzogxFrRl2tG1apE6bLgbUiZhvlv0XW3bNwvU54vOJ+W7Lbc5gk64PuYEYCtuXVtQDXWiqOaiwuEmtRRbqJWh9tisAqtmViKphtcD3tCNlBRblJTck48KrXS9HwMwSLB76u6FtOzxZtk+12oCfXZqfGY4Nj3QPXhViltUMts27BhNn4DxR9LWCGGWgX7ahhWG0LNsnlVav4jr3uMXDAcSIIlnSbIjp1IfUepfUzdK9VLTAbNPNgVeDDGHRmmVUvF/ZDSYZkp0dor1sV40QKJium+2RwTGe8/eCO5tzYfq5SANdA/WH5Oe8g3xjqYAt5+L7V/6WZ71mnRPw/UslS4mZkEoR67jzT5+1YpJvTlihbhxfYwzzg9JKSZjaCEtlLK3oH33jmwb789ZzyUVJcoWiUNqvFo95XlhxAdqY6RI+eRu9K76mX5CJGxx5xWsfUkKErm0fKajaG9OkC5H9gdn542LZLTOsTsjUuJARFCsK5bIggvOWKm2KvmbAdljjvdPyktrQohCRPsNo+TL4O0/0gqkfZi22hz/dMWqHm+fnUkfk5068gEP/O4SWP7/+S0lr9+wHztGkZVK+cq7/OUCjadtT2A8PDLp+Yg8yzWzZUz088Uwl3SeZTq6Kc4JCfAVsEDD8kRx6Ryro0zOVQz6tgvXuynWtcSGaqdjfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:48:59PM +0000, David Laight wrote:
> That can't be cache-line aligned - it costs 64k on some systems.
> Even on others the u8 length will (effectively) double the size.
>
> I also think it may be valid to release rwsem in a different order
> to they are acquired.
> (It is certainly done for other kinds of locks.)

Hi David,

Good point on ____cacheline_aligned. I added it to avoid false sharing
with adjacent task_struct fields, but on architectures with larger
cache lines (128B/256B) the padding cost isn't worth it. Without it
struct rwsem_sched_boost is 56 bytes on 64-bit, so I'll drop the
alignment attribute in v4.

Out-of-order unlocks are already supported: __rwsem_boost_untrack()
scans the 4 held[] slots to find and clear the matching pointer rather
than assuming LIFO order (covered by test_interleaved_unlock in the
KUnit patch).

Thanks,
Peng

