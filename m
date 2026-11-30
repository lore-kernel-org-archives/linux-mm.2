Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 118BF606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 23:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N93nSsWB
Received: by kanga.kvack.org (Postfix)
	id 9428D6B00EF; Mon, 30 Nov 2026 18:45:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F4016B05B1; Mon, 30 Nov 2026 18:45:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80BDF6B05B2; Mon, 30 Nov 2026 18:45:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 541C96B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:45:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D0939120150
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:45:25 +0000 (UTC)
X-FDA: 85493419410.04.64CE699
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id EFAFC120003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:45:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=N93nSsWB;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796082324;
	b=sTIhxBIoVkyT7UE7rqyV0xXZrJIk6C5df6Y04gir+VbarveyORSlWfwQSu5ZZ7d851u1U+
	X7iMhlvsIcmwbYdCGI1AxBqVvecwksQTv7+WBroiOvQLAbCb2krHDy1Jg5tK7ViyfsPc/U
	7KgjV0e7EzuQKuejGLIhBmXGBZr97/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796082324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ehSdumYVCv2nnVcn8/ywAaYZB7Z+QxRts1qYeRbfhSE=;
	b=7IP/jdLSR8qRQ7MI4EsDqDnGshDIO2YNlsGVDfvp3qatiYUrdM4lcbdKKzsUfI6tNGS/HO
	392NJYUa7UmRCbTgaaoMnzG2f/mVYFIvXmpL1di17hObRX9tv8EDslgs8AU/S1rvoUWo/O
	rrCaf/Csb82E6qc4HMbXwG4dtd04nBA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=N93nSsWB;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29316611E0;
	Mon, 30 Nov 2026 23:45:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2441F00897;
	Mon, 30 Nov 2026 23:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796082322;
	bh=ehSdumYVCv2nnVcn8/ywAaYZB7Z+QxRts1qYeRbfhSE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=N93nSsWBNwHTb6y0hebn6lS+hiul96aSl07jWJDftP0r+Hh14oTo9BKrx3mrkIrf8
	 nezgZJLCs8xQBR+e05jyk/49Dj2ktk6StFuexOAdLiQvUVfPfJUIClGVEh1yu6avFR
	 /imrfpaiL4jaZ7xDG9GWS2TyNwOQnmHloaZBtqxA=
Date: Mon, 30 Nov 2026 15:45:21 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>, Dan Williams
 <dan.j.williams@intel.com>, Dave Hansen <dave.hansen@intel.com>, David
 Hildenbrand <david@redhat.com>, Konrad Rzeszutek Wilk
 <konrad.wilk@oracle.com>, Luiz Capitulino <lcapitulino@redhat.com>, Matthew
 Wilcox <willy@infradead.org>, Michal Hocko <mhocko@kernel.org>, Nitesh
 Narayan Lal <nitesh@redhat.com>, Oscar Salvador <osalvador@suse.de>, Pankaj
 Gupta <pagupta@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, Rik van
 Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>, Wei Wang
 <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>, wei qi
 <weiqi4@huawei.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown
 <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, Mel Gorman
 <mgorman@techsingularity.net>, Alexander Duyck
 <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
Message-Id: <20261130154521.2a5f84bdee2669fc8a3fc135@linux-foundation.org>
In-Reply-To: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: iq98hcmc8mkd65pn98gjpp9apt83zqcc
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: EFAFC120003
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796082323-358016
X-HE-Meta: U2FsdGVkX1/3Kpc6hyNX7w/+i6ajKFWF+zeRmlK7uwRDxU7kWmnxKZR1yrwP/M+vsvPldG3xzLHyyWeCLwRkXZteEZWSOHAcdc16pbDGGNatzmw/j6Q+VtR/Mq2DZaUXs7TqlKd4vEcmoyM+EzSdfvakUG9+Hl3+tKi6VY1ITy7Md1jFEAwqVFwtnIsnjOolZ75xWAi1DSzPJaVcOdW6Katf3RaUESnk/JpXLO17QFjbP7W/HKmx0l9JZW401OnkIhBPZ0XUqDYl15DkVY4ZPZ0GTJtzyIqJmIFrOsLf1yFoC2OPVxxBDhA+6inEKNNpzNggTTVff9fkTS7npw1p+/mgUonoyGVn+plKbZb3Ty7+DsURf+tCBKGcpAJ0K6hqgs1ARs6ETPVvK/tOebcHXD2IDyvpOulpt5Db62DCHyo6P/MX/5j2cNhaW9iXpYljvl9NhiOQHkV7CpaxDfLJk2ufdufnR5pe/TT3dpfgBmVIgPX6lPhhjDNQ9E2yocX5hx0FlyU/ZeurJR9c0B29C1AwFqkT76NBiodEz6ZnNezvGI3Mz/UemiMu8Sn9tK8FWFYS8T+BdKNR4lmlhsNSudlVEeJ4+qUyMVxhphaWTxYjyKSA2yHZ5HNZmF11Z99Mlq3o/eNZR2RKNQD0sOxxzWu5y1DAGKyahrW1nCoKBLD1EkosXHAjc1gWm0e6q+ICcI0PqyQopghoVzz2i578A98C5ND1jpjZ8CJXYi9GADPObB06kvnBB76/zzSsh7Xx1Ba46Wa6H9l8zbSHpwCfGNS3M7mFVNalJ9Y6DxGPrEcW6PpaR6xLD8BnvapLZcsaYp33f+KrWQV3zz/Fhw4vaWmvfHJ/7UU/ihsTMLQQPVmIZJwv7AVzrwh7yFaS/fXPhB0XlpDAVRBSNM6JjGcXDIRwsN4sbjMb+ICaK12rUyUL/LugBKgwjKzvxhpQ0CaOernGkZDt+AL3AmfX7AY
 iO+NuhlH
 F3U/li+8gGfcVkZwbN7VYKctsUGwn4GLFED74RmCdPc9oj4k6yrVL8+Iysdsq+NWQHYviQe6POUaB0SnT9N9wC212fOphQU2DHnMUB5RF8F1oguRBqeP1UlaOK5y/34BYctBTuhYi4Of5miORKg3vIjORICw39vs0dd6bBGx371KMV2ycRqvPY1MYvavj3nghuEnoMxtyFsxl147Pj4KnlogTZCuAvfegJGfMiwYJKI10rKdhKd/QnXJ3GZJ8AGK4hm6YEIWQ7fEo2DRKXStshbuhF42uvbosfYuHsYZRQAa7VbtiZRDN/9yc84bM1kkoUywvZgzwgaaK5uJ19dG/DKwor81eo8TMnRgRPUPQT9l1iv5mWVdQX61fjYsvbow5Jg+NIP0+BFv4yxHHR1IJpJbejeheXeuObNzYPwXuHhDGkGrk3vu/bQ6vY9I6pwWJwwZNpUrqJX1C4CrRBIuJ26XFRQh+OGwhYqPSqr19JSxW4ShqlrXnnHfCtVi+uj61H9pQrDrxxvRgD+7nCGKw5Q2LORh9/mffB9x4k3P3WFB4gGOIEmUnd4QJqIUkVt1Ad8GCbFVVzQH+ptI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 12:02:56 -0500 "Michael S. Tsirkin" <mst@redhat.com> wrote:

> Free buddy pages are excluded from the hibernation image, but the struct
> page entries containing their PG_reported flags are saved.  If
> PG_reported is set, then after resume, page reporting will never report
> these pages. But this is wrong: the restore kernel may have written to
> these free pages while loading the image.
> 
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
>  		list_for_each_entry(page, free_list, buddy_list) {
>  			unsigned long i;
>  
> +			/*
> +			 * Free page contents are not preserved across hibernation.
> +			 */
> +			__ClearPageReported(page);

peeve: the __FooPageBar() functions are a micro-optimization and
they're scary - if something else can possibly get at this page
concurrently then we have a mess on our hands.

So I like to see a comment against each one which makes it really
really clear that we're not adding a once-per-century race.

Either that, or remove the __ so we can sleep at night.


