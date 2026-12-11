Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F335606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=JfDBf13P
Received: by kanga.kvack.org (Postfix)
	id 564326B05B0; Thu, 10 Dec 2026 20:48:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 513456B05B1; Thu, 10 Dec 2026 20:48:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 429BE6B05B2; Thu, 10 Dec 2026 20:48:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 177CA6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:48:26 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8A251C0710
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:48:25 +0000 (UTC)
X-FDA: 85530017370.14.0630FB7
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	by imf08.hostedemail.com (Postfix) with ESMTP id 99752160008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:48:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=JfDBf13P;
	spf=pass (imf08.hostedemail.com: domain of 4504.82.35ca3000027986b.20e95ef64b8bbbf8b82a72740f0d5b80@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.35ca3000027986b.20e95ef64b8bbbf8b82a72740f0d5b80@email-od.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796953703;
	b=27Nr25bbJs8XRCGVAg2FJJViigp62sMEZLOCzCWnZMqOTfBZAm7spMtnHEawxKxp8WhcY6
	wyD0ukTQMAz2Ul89V/gWYL8QwlU/cEVQB4pxgFzbxCMz0IlFj5xuxlGpW7t52mvBi9J/dC
	bZo22KmaMh54uc/V3FAEprayj3t7zGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796953703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=z/TQiAqEF0FhLvKgrkrM8+wpVmqwNZcgZze3gRnChTPE4Ja9l0I8wZ+evCuSJx3KP9++Pv
	NsMyMtwD4M1iE7v4oxskuscVX3LjVesX49Y09FoYfzNrKVWl5A0lDQce73qTO26lwmLgNf
	sce6FhuNREoEBmhgPlVRKQveIxcdAXI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=JfDBf13P;
	spf=pass (imf08.hostedemail.com: domain of 4504.82.35ca3000027986b.20e95ef64b8bbbf8b82a72740f0d5b80@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.35ca3000027986b.20e95ef64b8bbbf8b82a72740f0d5b80@email-od.com;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796953704; x=1799545704;
	h=content-transfer-encoding:content-type:in-reply-to:from:content-language:references:cc:to:subject:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=JfDBf13PbjBI/xMLfQjjgBUtPJ2v3d9+pak3IQQiGYmlFyoDe683Bj01VZPKlZIUvHeL72PVvUIW0H4o+/jv2ZavC18pmLJtSCEobS6FxrPclz+lxlYoPy0svIzMlZx+yyoVy7qjOrWa/5tak0ZTHLIiA/rRQW856Uq9dd9zDkc=
X-Thread-Info: NDUwNC4xMi4zNWNhMzAwMDAyNzk4NmIubGludXgtbW09a3ZhY2sub3Jn
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 2EF102CE04A4;
	Thu, 10 Dec 2026 20:48:20 -0500 (EST)
Message-ID: <e2b7d945-8325-4248-8c94-88a2f0ac8a05@nalramli.com>
Date: Thu, 10 Dec 2026 20:48:19 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org,
 acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
 <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Language: en-US
From: "Nabil S. Alramli" <dev@nalramli.com>
In-Reply-To: <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 99752160008
X-Rspam-User:
X-Stat-Signature: 35by9odg7enyo4xgx3pmjx6pa9akus45
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796953703-454366
X-HE-Meta: U2FsdGVkX1/NCLqkz97dhDY+vdMo5IuDAAhMFlEtYKfDgUtrNY4wvjjHKJHt2MNvunqgRNQrCchfeEbJyQ9qMm3/eas2/9h5FsfddLlbBZHWiB8yWNZPi9MhK0eTl2QMXaX/mXUuLyhTwe6HQDB797tVF0buaXFCBvOJVj0qZhuI5jAxeug0ImlUrU+yeT+Tz3eRiy6KdA2NEHqY7X6PydTYktJj/qWdIrkrbKv1BP2WxLkMoTF3EWoOSOn2ngLO8n5SnsBXYPdix5CIguK7toek5JJsYhx3GN+vQ48cncidHaBPY4k0UiQjq5Kl97HX7c5KRaOyL80a3YHl7QzqIT6bJa6klfLy8MAeZuSm95fVrTfzsoytoql4eg2mpl6hMcuuyU1/IA/ULcDX56fvE3Y6Q/HoTZWYMutCO/F+zp+DHO7fTfmo3Lny37q7Xb3YE57X5M++b0B6VSnFXVeY+lAjSfz82esS/qxq8njgUTvC3AR8GFSZ0Ws4nm8p92tHwWFJD+KmRoqKP/xxhTEtTjFCUb9X0A8MUDstdHXKxyQF898DJtIoY/I/vLMatHyE8tDXCujRvDII5U9nvlql9BxQH73foEIdc/s44oKgFwWxrf3IHm3WVhAlVWikPwiVfPlCKwT2P/ZG1yAgd7he80dGcfUCiaxfSFwdJlHDjj2nDYY/WWAjiMTM931Da4DLZGGQnd79Akz043xuY+eCAVmOIYXxFvMGYUU5fWb3lWAHbCLO6orOb4UjEskSjCrRQf44sMoAOE+uvZX3lPQ1OfIM3HlxSJW4WshN+ekHUbii9O7EfmaTWvdkXFWXXBkgAL8cCXO3cSEhrCpnSYh3C9Pv6whL8yszkpWtMN7yxAhHvNUX17kKOgB/Vnyy/JgPCniEK9UyWlEdQyHXNLvP3Q9zFZufF8HxMsV01vHj4XTswBG1K037BbxaxsB0quwCNktl8UIHpNJXxQttxxr
 lS3fAsTI
 rm2VMluMRpz9T0gph81HvQKbnNi7vdA4XTPPpg4Z+c/7oJdzdUmAzpu8PMjoDyWa3BZythcKRUfUX611saYjRlCZ9IGx8jShHDgXU6U5O3ce5dCPV0XpjCsXwjDvuvK+7SvV6WTg2x+FeCqNPCmd3VKnax55T91gy0yPEe5zOQDZdto8qVtE1lp9TAdoz63sWUziraj/xhnMPVIf/ZMJJ0wd358T8JqqT673ukGObhCkDtz8Qqtczs3WNFfKcU1X6pdK9oI/TLUzFxoWWkF+vqOlAkb2iCMsZWEYSCjEnh8YdtLT3RNgUmfZOqSS5+/6bbV/23SrVpaR7qxcvYxABsHaqv+4uJfJtZfYUWeBn0NcCidd+iFKIK33QXQSc4M70CzHd9XJ5nffwpuTTJgj0Hm8d0MlRz5AoowM3JYabQlfcI2yOpzL8mrV3R4rCxxbcfkTO7xJecxvU3I5UODZEYSH3YfjOnnIlp6m/uxg9Dxl3cB6EINs91GRGvSsQouuICRrYRgCaAjuhNXxXCEWZwaT2Qt3E+zDYsT2wFcjnXr34QYsN/vuz462Epkx/iLkzR6XUgnCMPAkWJAC+Mrs/7smxFsHvno/3aeJybKTi4pHP5ptBM7JYUydpoJDDqkJAcyWkPzS9gDuOtzCpLxOzwCAIEDLCGzPKtpM13v/kKIWcrwjvyy7+FTap12w8K9J+QCRNI+ae6x9qgV3oIfqTDBsmBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 01:21, Andrew Morton wrote:

Thank you for your comments.

> There are obvious DoS issues with permitting unprivileged userspace to
> do this, presumably solvable by observing RLIMIT_MEMLOCK.

Good point, I can put some safeguards into this system.

> But isn't the simple answer to mmap the pagecache, mlock it then go to
> sleep?
>
> Turns out, there's an app for that ;)
>
> 	apt install -y vmtouch
> 	vmtouch -h

But this patch provides a way for a userspace application to make the
request directly from the kernel, without having to install a separate
tool to manage the pagecache. The application already knows the file
offset and size that it wants to pin, so wouldn't it be trivial to just
call fadvise with the new hint?


