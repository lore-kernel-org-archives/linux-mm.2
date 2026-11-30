Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF8AB606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RfK868aP
Received: by kanga.kvack.org (Postfix)
	id 8F3BA6B05B4; Mon, 30 Nov 2026 04:30:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 855896B05B5; Mon, 30 Nov 2026 04:30:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 791FE6B05B6; Mon, 30 Nov 2026 04:30:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 578856B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:30:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CE263160989
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:30:07 +0000 (UTC)
X-FDA: 85491264054.04.B4ACFE9
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	by imf02.hostedemail.com (Postfix) with ESMTP id 68C9D8000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:30:05 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RfK868aP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.1 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796031006;
	b=iWwgw2kTOzt9clx2HqKy7Mu/RrkkRcACTEQlb07rth3GzclcVG2d5Twr+MsxGvpx301XaG
	HABeNYgpAz9XUCZQTtUwQPxAqzN7+35INaS8OVK5DjuXqR+venBYaGIELy7mBoVEYGx+6p
	4u5tIldxLI2geiwpmputT/748eomZlk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796031006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KxTYLmGoxUbMAcyN381wDTaKczhwD4giB38M2cCQFdU=;
	b=rp/ibk3Br4/8mSyGOboyyQ8wZH65nBGhVvohi8vSB+plvpnDmFY8yGuZDLVWYmobkUNyLK
	Mhw7jxnVdYXZuIwXXmhRjfYxE11xy7gzXGK3KWcoeT5pLypOCFk484jtKTtJZsoDDd3QSD
	oV6fx+bfZ4V67nJmIZ7bNdVgIp0ttzM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RfK868aP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf02.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.1 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9nGISuxggWJfzkfYYKn29VeIdgT92g4R/TRdTDUw8Ak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796031003; v=1; x=1796635803;
 b=RfK868aPG4Wgm0xrg9+0q85NtgrRMyrbwoQqOL3KTezT8PHu2qfpHoUWgMGNNacUQcXNbcGu
 PjjFpGTWpaX62g+lagCtQ3yiR1LXL22x/fzrEANQVpmcuO0PRLf6I+WXIrKJDKuzvZxSHqVsdxq
 WpMXmrgFQKYLGUlwDUsbDbmg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1be3f565dbbf466d;
	Mon, 30 Nov 2026 09:30:03 +0000
X-Mizu-Trace-ID: 1be3f565dbbf466d
X-Migadu-Flow: FLOW_OUT
Message-ID: <3f3a6cfd-f2c5-4f64-a475-01c2603c6793@linux.dev>
Date: Mon, 30 Nov 2026 17:30:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] mm/damon: update file intro comments to call DAMON
 just DAMON
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-8-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261129191416.92575-8-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 68C9D8000A
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: n96469n1ku6bau8sd6bqx5mrrqrfb6bh
X-HE-Tag: 1796031005-483348
X-HE-Meta: U2FsdGVkX1++BSeiZ/Sptc4HoLJxpy8nNjdiTxchAz5XKpk51PDT6Vk8prVU63dHwc5bWJcsG54Yvwnga0gRgq9TuTOb/16R7cNrVmPCjEhmb22cvDG4Kaq8wrEl/Kqjb+68QkUWFaaSR0y4KYvfQqpQDAbxQMOE8nBzq33erEXFDSRhOITfhVzxPwhdXXWaWeajNaBHFUVBSxYewh7bUmwTzT7a4l7SJdxEiyVeSVELgzmoZfhw4FhbP3fGuAWGhc5+47iTLmzaNSysaZKhoKNultCWQK2qIfvjjYR7mAJhiAq31NL/08Q88hD37XcZC3bqCwTkNU3EMuiJDgiOUCuM5eKZlfOvveL8HXmwQTuXsCSVXdckrhv7OApArCZAHxWZ4HxZNtmYIX0DUuSDarFg2+vu+4LY/ZfTTbBuMeutWYLlXnOJr8wEutfV+gBOS5umUXAhYAZO1mgsNa/jWKe++36DmXb7r7KWRBmGmZdIa3z0d+BSeKAHVxjKTiDyV/21goVEHTmhnL8zj/qYevYmYceTgg5xv7LLYccCsF6VPFRv60Y20CJl3TMzJdLOO5ffJz9FgFrbyDV4OKhwYfpR3gN9LQ7XqTiX1yHwCd/MxFEoe7nDpRXqR4l7rF0SCFlt9WS9djg8zpKjFbUYJWdVvvWqN6f7hws4H+x7m1FdUQEgeRZKJr7gzoEmnkDSBQQ+m6obCJE4nTYg31zO+pfUm2TQiyb5UKrc/qJXBppWsFOXnE1yK60ZWcl+1zsbFPdlcxzwraSH4f0aY5CjjsZq6hJqo6OiioyzkAzQ4d0IFoNsHjMQ2wA2FYccQ3sYH2zQkd8zg70FdYU/rG8e2vLWFhDuKkBulal9JRDdXj6H5GjsaAW+3V22eOJSEOXqUuWMAzgR3UqEPH8XnUQuMwBlo4H+GB50xkas13qGFm6pyNW34YvWOysMjkKLU2AMdKL6Yfp5Um0S8PlMYaA
 sjeZytpS
 xBo85kLbBV0HM4MMSL8wBlUAHlMYJ4++f1XMYO1/towd2eOuWIVccQ76x5HKM4xC0fcLuVJ6yLKSmSdM5NiG6m0PT1E1gXoC1z+GHPv9EziZJQpVnDIsIm+kVpvVnYOBGUe8hMFDXkWrRf4TLMSDaz9tQbgGatLg7v+5rIo230cEwGzC7aNVYXgfettz74lsuclwjXpcZMEFhKCaCZDioC2dUI4g5L7BGezILjEPeexjtHSOIk0zVdrl8ACyjNXz45FvUgKoioi2SMsMciNumXlXjH7uWQ8n6QUFOOZqPb5jRfcI1u5Sj0MDx65Lu5mELy5NS5zK/svFYKIstckAOPOXvd9sfkAsPiUyzuDTMUPpOZGEdrMcCiWjae0rUz/R4+/Dslalqxi5iWYffv8CW5XTqob1EbJgIucaXBBturQlFVKAb0SiYaS9bsaOdaecJRZoQv4auKk511iFqszzNl/bj01kymixfm1TXFgXFqMNz2OIIIriUK+eNcUBPIesMFeNlLVbZCLzSOHgrdpjmNXHDRExghzgdHNh3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:14, SJ Park wrote:
> DAMON source file intro comments call DAMON as Data Access Monitor.
> Since the introduction of DAMOS, DAMON has been somewhat more than a
> Data Access Monitor.  Update the comments to call it just DAMON.  Also
> some of the comments are not appropriate.  Update those together.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

