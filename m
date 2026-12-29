Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F043606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/OPbVOl
Received: by kanga.kvack.org (Postfix)
	id A1D7B6B05B0; Tue, 29 Dec 2026 11:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CE0E6B05B2; Tue, 29 Dec 2026 11:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8964F6B05B3; Tue, 29 Dec 2026 11:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 659B76B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:15:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E587D1C4104
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:15:53 +0000 (UTC)
X-FDA: 85597521786.01.FDE0A16
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 138301A0016
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:15:51 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/OPbVOl";
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798560952;
	b=8ZyK3E1P8TbOjEu94Pi/aAk91I2IuKXHMYPLRLp1pLVA+wE1X21ueAvJ03b7coVexzvFgv
	LUfhhGtAq0eCFT7O9zAsqeraBlM6PKXk3vyqyXGaeAg3ppnYkh2OV8YbAfY8xax1Lnevh6
	cBjv54r4HiEdjrNLM5SzbT4YBYnisBg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798560952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8NL+ZcWqWuSS8kUaVhCJDXEGW8IF4VA9lqdQ99iHy8Q=;
	b=DjwmRWFqzhOWkLVq4v8xTK55X8PNA5uy8Ldm7sONwv3o4+BQh/hdu55X0wqtT4yizJBQXY
	5dg0hxtxmani/4lLlXAfW0PeFwluqo6rLSQlRBHDJ9WQJ4wq0APsgdJ27OWEvh0KDOU6XG
	1m82IQHO8Xu/HlpPxaDmpPcvsm2IepI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J/OPbVOl";
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F32A9418C6;
	Tue, 29 Dec 2026 16:15:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E0A1F000D9;
	Tue, 29 Dec 2026 16:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798560950;
	bh=8NL+ZcWqWuSS8kUaVhCJDXEGW8IF4VA9lqdQ99iHy8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=J/OPbVOlmY0Rohlq6y42KsvcYjYffiDYV0ItyBLvFtF5xzYttTSm4kfSd/WiHJ7nR
	 No9jju7EUPyZouhGPsw4ppG8nfcZnFsW4NJFXQSLo2Cawkm61LvAvccZnHP3d4kyyz
	 kIUkPwf0SlyE/K4kZHJ9PCF4La0srvjgU/V4Hi+NIUnNXy64hifClEOe8CHPQWPD18
	 jLsSp1KxvUZjQqR6qLn/76cxR0Bd/96ExzMCQp3934sb0KTBuX+/4/7qmep/THtimE
	 Cr0tV/WrE9DbuDc9q0t2UgN14YFy6MxLbmr7b4GrPIrlpqqxusT2g5XFwT5V1uv0WG
	 TltTi3Q6eie4Q==
Message-ID: <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
Date: Tue, 29 Dec 2026 17:15:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ACPI: prevent memory onlining during dock undock
To: Partha Satapathy <partha.satapathy@oracle.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.cz>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, linux-acpi@vger.kernel.org,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261229063605.3697802-1-partha.satapathy@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 138301A0016
X-Stat-Signature: ij6wxscpes9ohb6q5u8uxto64bh7gkjt
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798560951-60595
X-HE-Meta: U2FsdGVkX1+gfonYAPbs/kDz+YCVar9+hft82hjd/Tbkz/qkqjBXGNPMQscbbav8V+3iu8IGV6XvSLa8sk7TY6j95K4a1hihZf1pw5ClD9uNIFt1tflZ5/sQzw6TIAoQgLh0kgXSGbT+ivgc1+24HHdF+TvgI9EXlJZIdFF68MdJ8SQPhKCe8xYK1GsfEW77baY3d20yNRu4bAW7IPPK1a5sZPXVNlWBWJ48wYB8SSOyeplOrImKtkw+gVY5NicYp0ruN4ooGDAD9Cva1h1ywbWDa6bZwnlFd27NbMgDoCUjxpwrLzcchD8TqmHaIT1gi0Y5KyKdo9PKcpd61Mk30pr+3ws2bxXZRngS6iYjOm3rWW0Ppbvesb4aMI0MkAKVFpm0MNz6gp05FlaSLYzjOFYZmYn035oTqMFMv6hLTdd4jesTteZQyRlvHbWH4oxmjcZa9Vh4S+4SkkjQSPj+VN2AQG7riAmmaVQZvZYych+vdyt06exhnbhKd9pvIaJBdCrImS2sXiz6RTWkgk0wDfqj96L5TuuL8sAo3/AAxX6g5jXEta6JJuGl7alUILrpFZWlnxaHOGsTT7Y0kB+2UQ6Vdwqb+gLBC65C4oshZQjPjv8fynJWNn5IndBIgeVWLxWpYd3zgZoOOs+yIf9uvDLo7OByIBSxvF3IJN3YkwCTlzri8iQw7OUrB58OjtipyOwBOwWGg+CkRM6pmswutQ+X4E+7XYFMyebYMEHhfh3+z6x2DxBTfCHQpyp18sSwoEZq2ju/cSOOubv6C0sc0XbBEO5buY+C0nX6OqYDpMr15R22HPpcLj6bmmO7Y6C+xGB0f5u9ZkzquJzYAtBOI/tWPRCTdfueewxGmIlwR83iB1hAD4NNXHsOMjdO0ONVq+p7Br6mr+Yj0TvmqG9C4Y/vNGqKuvDScQEngtdjhpnIFOSjab7/fJNS776Xgx0LG9Dw6UuvKAPr26tMmlY
 vF2UfBm2
 k62EnqJfdtE+/j7snap/htJQwSd63I8MuXIsvSeasidjv8nJwuTkR0Wzol7ZiqGnMfi7caORx0qHOLBqcVac+j1jKeDNw7Yro6nkXBjYQdI++eXl80dwZU2Ug3M0Rd3GWJImGiJvi/Boizq6piLQC+nXIYnSD6y28/m1pd6w2Dxi5Jk28qZoF44ehFKhX5ue8L5noNNw+LrItWjWV2biDmkJGgGafe8DOENCqlwiRyRwh30xemK2M8sXHLlgP3hFI3CrKv3XDqAxN37slzXAI1oITdLohxuXE95gnVgjiXO2+Qmv/wBbsURTpXa1xhwErqy0Sf8nvuEEQXGKw8JR8sCuHnSiFwjIajfG9lLSn/m7ut/Nvzz9r8RizLkhy85BnY8bw0qp0D1/1DAVHFdusShptfp9njdsyuMBA5HB34RMWXnS9plVxgT9nransJRaVtjYri01aTj6F2rfgcjogL7T+BNzcRPcXzfMcghVrL47ABFxlXXS76JBbCPIDdms6fxQu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 07:36, Partha Satapathy wrote:
> From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
> 
> Hi,
> 
> This series fixes an ACPI dock-eject versus memory-onlining race.  A dock
> may have an ACPI memory device as a dependent device through _EJD. 

What kind of hardware are we talking about? What kind of dock are we talking
about? A notebook like dock with a DIMM in it?

Please provide more details, so I know whether that is real or even something we
care about.

-- 
Cheers,

David

