Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E1BF606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WQXjr+fu
Received: by kanga.kvack.org (Postfix)
	id 2858B6B05EA; Fri, 11 Dec 2026 11:18:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 237AB6B05EB; Fri, 11 Dec 2026 11:18:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14C566B05EC; Fri, 11 Dec 2026 11:18:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2F026B05EA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:18:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 849B7A880F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:18:22 +0000 (UTC)
X-FDA: 85532209644.02.06B004F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8378EC0005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:18:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WQXjr+fu;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf28.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005901;
	b=lXndlwD4A+SJchcfmVXqtLOjx487O+lFlpA8GEVkwIDtg51HOwHyz3pl/mHRJCCrbiWTk6
	lry95u5Kklo45Uxi4WS+osXZq3slrWkha+VSkUnmAT+feZnyVFvtCEjNXRLaY+cV6wo70+
	MSogbtySojoJeHPU30JAhR3VwAVzDHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OoqC+UOdYHnFY5gLmCyl4KfcpeO4zON7PLllH/GcuNU=;
	b=YO1AYDHC2/bhtGTe1F8Zu/xOowh2kKDp6x79ZFKrSFw6jkEI7CS54fZjHqYMgbiEolN98y
	A/C1/6PKYwv4jHQ0+w0YzB7CyI5Oo/GNNJPm5JJ0LzbgksxRUWvdIOVZETLUkw12xm+03n
	HB6YI8TYeDmK9dl0p6zc+lzFLcBecww=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WQXjr+fu;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf28.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B129E143D;
	Fri, 11 Dec 2026 08:18:16 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A0EC03F632;
	Fri, 11 Dec 2026 08:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797005899; bh=NOnkwhmClsYlK8cC0WnLmmwfj6T7pAIHVtzZ71VdmQE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WQXjr+fuAm1lAkl17B/bR8TUHjo9I9X5QgyHtIWc6tvGHL0QlLOWNdnChPNhvCXji
	 IetCnujfpConT74ZvvsxVYmoV8kNr0c6TSiYNEU/ybw71XLECNgcM9f8b7R2aKf+Q0
	 pKEfkMg6X5i+Hjml2Ojhs1S0iCa+AfLDr8YwbI1g=
Date: Fri, 11 Dec 2026 16:18:16 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
Message-ID: <axwiSPjQXBY1mQHs@arm.com>
References: <20261209184201.2577149-1-stefan.wiehler@nokia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209184201.2577149-1-stefan.wiehler@nokia.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: h6c7b8mu8phdgbpyz8n4wwkx3sxsr8uc
X-Rspamd-Queue-Id: 8378EC0005
X-HE-Tag: 1797005900-758316
X-HE-Meta: U2FsdGVkX1+rcz9oJ86Nls3nUFon/QPUKTYIOhUUWoX6XAKTeBDRwCDOvk6JUpF8pLsBvCuepRmo15IaYCsvEVL8HMIsW+iTD5dx/vLNd0ZrgI+vCri9KFo5jXhSmU6p5br1MfUgVatVePZqRIP6iE0rnAlPgeD0j/j5k2kJ9ZcmoP4dS7S/DCtakjuyLiUIf9VKoIfqNl68Y/L9IgP90KOfupUB0YNzSHCn53zhyy3cT2Ib1azuyITd53n5NXNblFKtuddLUtHFGolwYAyKJ/C8Eokxd1HKvql7Gvav8Ahc+p+lCFmcyfUADLndicpJLHh611cqTC1wxNtMkp9AI8/Lm7rAq1iNpNidVEHsAiAJwvugtjH9XoQj81TCPIC9oOtb/oUz4SoaMVg2JSOQrmeKLbEJo5hPoF26TS9nTB1SPY7it8bfeXPy7g8YYT6b2gUP/uxINIcZVewoIE+L6JVWEY4/776+HYoz+qQ4UOriGH5XSod45KX2nh0qL0QVFVHHAH4L3BWHqVv/xiT6V2ziA/dLHFWY+X1PCjKKK/Ur9kP6MOWQLHHPvXnu7lXebhIeCxWtPp0Zf4aXrLExC9EYYE//YXh/MQQ/lMSaWVUe50HKLRpz+ufHQ5ejx7oCmrXh1sqXtKV3zKsO+R4/WfGzjn48GAtYJKBjnFKAb99Kzo+JMM5jika+FqUkozy3UJHm/qbZbE4urAFC2eunV9eBYt9nSpmLcxdL47+4mKb9qlxx++NT0kNMenvikflwGz860u80z75LdQKK2lcADWaJp+f7VlZ/+VWtJ+rmcwWdM51PHtLmGicnIO67WW5MT6hLgCyR3yoNk6MvbBU6IdVEbUnsLUeqLKW6P/y1RWI2MIY5HJJlQ9Hac7+zQkFNsqnQVXc6IHjNTe1QMgXdg7ERnTkCYDRcjCY3GT5wCceu9NJkTnDbJrn/ribkkgtH8o+iU5b6WJTILQasqn0
 W4IWiJyO
 Gyo5j7gDmnutI4LiqLfuc7yxC+jrs9U+0JbHfvyX07Ec6ASOkpO8lTGDbbzf1t5DkSC5VuSI8rRUKCaQvC377A0TQcSvId+WX0yJ6RcxVIoczwE35K7R31/7e9ppoBvdifePHcmD2KhAXOckRkOIhJaueKI2zqp4el1AV0gPyeeQXqkCbVO3sKJsbQDDp7Et6mRhF0apCEYQzVgvnaTIIAh+gegIqerCQKxSuxCxa0G+Zkn1fJ0nhD9bqrqTD91fTIaYkyEcJ5aH/GPkXaSx80mVlcqzJa7LAbbKKKgJMLr4OYP/WmN90QATIbJqyHW3COO2iRrl5M82a8Ya2yIc0q9ZM7opd5vEzYJNeXaV09XhHA+wsXDzOHzN3DdVSsvgI8xzIjvhhlpSh/HPgtFvUD3MsE1NbuBkPc3tmtKsLHI4u35v3TpkNVUSWQG7hr2MqpjeW4kWZ9VNFpa79ZIO7510YqPMTYExgHGE6AzLsoHnlSYobtTDp2DmbltEEjF0DwdsfG9Q31aGna7jPcfgrK+wKAN64kgyZFMWi1oDJp4FvgVG3SvK6a50R07WjNThIwEEaPc26kWI46MrYpADD/QddBst+B8BN3edb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:16:19PM +0100, Stefan Wiehler wrote:
> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 20c0eb41c873..097bb0e2b4ad 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c
> @@ -143,7 +143,10 @@ struct kmemleak_object {
>  	/* object usage count; object freed when use_count == 0 */
>  	atomic_t use_count;
>  	unsigned int del_state;		/* deletion state */
> -	unsigned long pointer;
> +	union {
> +		unsigned long pointer;
> +		phys_addr_t phys;
> +	};

Sorry, I haven't fully thought this recommendation through. I realised
we need all the functions taking an unsigned long ptr to handle larger
than 32-bit values. A u64, while it is correct, unnecessarily leads to
64-bit comparisons on 32-bit architectures.

So, could you drop the union and use a single kmemleak_addr_t pointer,
with kmemleak_addr_t defined as phys_addr_t (maybe with a comment why)?
The helpers would use it for their address arguments and local variables
instead of your current u64. That keeps the tree arithmetic 32-bit on
kernels with 32-bit physical addresses. It removes the per-node
object->flags read as well which I think was safe but something like
kcsan may complain that we read it without object locks.

Keep parsing dump= into u64 and check that the value fits the
destination tree’s address type before narrowing.

Thanks.

-- 
Catalin

