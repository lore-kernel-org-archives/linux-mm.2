Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2417606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nb0T5dJi
Received: by kanga.kvack.org (Postfix)
	id 5FE6B6B05B7; Tue,  8 Dec 2026 01:21:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D6D86B05B9; Tue,  8 Dec 2026 01:21:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5127E6B05BB; Tue,  8 Dec 2026 01:21:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2DF4D6B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:21:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B39101A09FB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:21:13 +0000 (UTC)
X-FDA: 85519818426.17.D04C882
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 01715180006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:21:11 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=nb0T5dJi;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796710872;
	b=qK5S7ebwd1mYHSnI95ZnvjokVmq8/xDFdXxqpmYq88cv1X37NUHrYesKR+Peghy4SI/vii
	MmKuxEcMtttYE3TTtgu0UsFWfqd7m8I1jfuW/WoZX2hqy8imh87qQQf9j8geOZqKVE+Nup
	QCEcmyhwzRT2E3trJYrtXkSfhkBso2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XAFXnFy/FM6U33lL55KEobBL28xqpTeTT1qHZLo6iu0=;
	b=DkJ+ivNkv6my2ii/Xb/QtMPKKeK/VB4PBwDubxAcyjepqUhToSiT2vQp2ScPNt8fjWqrz8
	1ekyuSPv4lUhZzvf3DKGAP479CUbgSIJmrlfI/T5wwXSOtsxgmRs0hFA0I1RxbrYuBOA/t
	9lQkALT4Wp1988uZd4Pj6tQ1yR7Bp9M=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=nb0T5dJi;
	spf=pass (imf06.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2261643522;
	Tue,  8 Dec 2026 06:21:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031791F0092B;
	Tue,  8 Dec 2026 06:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796710871;
	bh=XAFXnFy/FM6U33lL55KEobBL28xqpTeTT1qHZLo6iu0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nb0T5dJimXWOiFuijmEzsdseLA1ZrBLs++mkyM8t8U4W+Hwg/rQSfSEBkekpBW1wL
	 Lj5fRrobrR3JNiA0euLjIcIc2JfjQDFWbkznw1uQwlp+JWZ8UucDYJpG2156Uiu77M
	 Cl2Cerf3DFES4UIW2pNIxVt7ncHKmk1Vy2vqRZ3g=
Date: Mon, 7 Dec 2026 22:21:09 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Nabil S. Alramli" <dev@nalramli.com>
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
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
Message-Id: <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
References: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 01715180006
X-Rspam-User:
X-Stat-Signature: 5w6tgbwkdfi96wuaea39a1u51es36h4u
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796710871-368597
X-HE-Meta: U2FsdGVkX1+1mZ3sZtIoLGGtEvvRCbProFdCuVP8Mrarc+R3cGunD7Qoh/CAlM6ZEp1NTpYnpUxSFtzas3nMZpZXs8dyzXhgNJT7qAcnuw6Z4f67iintqm4489ryUcYGGbzVCEuS78fG7T2jAXhiARbQZ7c/1AkrdchQgrhP1JTHTf0hBq+p/P/vcLqwH/p8K9N/SkDwalOWqeH5/WAfaEGcvO+7p9a99yESZIjcpcHGwhscCkW/1CExVmkDXgq5Nn1baNSVjXYtr/SeOvbvXxUc9l50Zu4YMor3iEXT5S7m9e8q1oR5iMQpVge1uMvWxsTedpZZLFAcM1BG5oq0h8jWjsRIKWe//mCsNrzPH9bCRXDTwd7BgkvT60LqAzSzQwOvArow/RJVbvfGuifNECpvoZwFYZLHR+b8fReGhdVt71xpZQ/tGZi0ZFknIIjwTVT28zHKiEYUqWV4FaWPPxAKKujaRKoJrbcd6ownb8WthClldf8OJiYduKqINZ4MuhZ4sy1fRbn0E3CMcFYAHHcY6pjXZUpiMOed++KgPfnxnmRUNucEDlcO7PVrO1EUX7sL0rXPk08yy2xrxBts4DH9aiQupLaGO8UVAEmT18k4W+FkOkHaa70LNukZEAbl2GyjXRTXQxMtQonv7bukVUbZ6WIMpe9CHArmRoxGqC49Fw5Ojx9gp4rccyecS92TQMu/UKdkohu9H0wly6k1UbJYGYHBZML13eJage6OlZBHn5qgozBuAMDheEzop4hyAlW0aFTGSY4cKIGEEcXoJPYlyjooyETaSr7XoEsmtvV4EizFWnYL8f4rXCwNokoGBr0tUC8b5aPAK9hhz2xcuJLshK4ewZB/AGhnh2WgQh1amlLReIiw4cGQwW6bWxdwNRSAVkznpi4Kzw4hOq5Ioau6vUb+0G6u/ezexmLDbBvOiz46B9QMyO8MSzP7iPhXbXB2EQj77av+RDWIkCP
 lifVSHsF
 GF1cQ1ib1x/bHc7SRwPmBVo5ujZCYo27D+GpwFi7NVfrOcbHMJbvx0ZY/B4N05GpqpumilHRUQCMEf4j9ERoQuoDnEfS0xjItUpiNqu3zykUHicbdmeqHldO9dfBLZWLVGuu4lqzDgVg9fWsYmgFAR2lsOuRp/cUdqi/wqHCEjvwRMPks4kZWidiPMseydiA/0O+1RSfWJr1KFLQ9zyIS4b/qrr5ImxWwgEAXnbgVvN11oXiqWF3s33WDxFQ9VpUfGe1bYD1EyI3svptB38U0zr5Re4ZRXjUuhgs5K7mHGlHRC3GMGgdCYktFhOjAiSkVL3HUIiD9hvqaMMsnUfZVj0Q07dk1HD0g13mOHAYF0/GcRTdZeqt/ES9x86BZqGkROFJG8pWfT43EOwMtnPzbpP1UnTQWcFBvf+vQ8VCGaAns2cFkeMEit/oZUwrox8TLfZeoUTfVm6EyV24jzhFVvj+imK/kUcPxWk0XYw5Jn+YfW4s5YETHC8C+JjqbgrYuOXNJ80hkgVuWQ/TUe93qMPN5GWabw0l8yGjS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  6 Dec 2026 21:58:24 -0500 "Nabil S. Alramli" <dev@nalramli.com> wrote:

> Under memory pressure, the page cache becomes a bottleneck and pages
> constantly churn, leading to a major reduction in its benefits. Certain
> userspace applications may have some intelligence regarding what pages are
> important, and can help influence the decisions that the kernel makes to
> improve performance in such a scenario.
> 
> For those situations, I would like to introduce two new advices to be used
> with fadvise. With POSIX_FADV_PIN a userspace application can tell the
> kernel to permanently keep certain pages in the cache, thus avoiding churn
> on those specific pages.

There are obvious DoS issues with permitting unprivileged userspace to
do this, presumably solvable by observing RLIMIT_MEMLOCK.

But isn't the simple answer to mmap the pagecache, mlock it then go to
sleep?

Turns out, there's an app for that ;)

	apt install -y vmtouch
	vmtouch -h

