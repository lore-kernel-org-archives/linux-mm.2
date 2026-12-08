Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11C1D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=ihLVI7B3
Received: by kanga.kvack.org (Postfix)
	id 2F54E6B00EF; Tue,  8 Dec 2026 00:48:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27E9C6B05B0; Tue,  8 Dec 2026 00:48:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16D4C6B05B1; Tue,  8 Dec 2026 00:48:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA3736B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:48:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EB7CCC08E0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:48:44 +0000 (UTC)
X-FDA: 85519736568.15.C9465FE
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	by imf13.hostedemail.com (Postfix) with ESMTP id 023B920008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:48:42 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=ihLVI7B3;
	spf=pass (imf13.hostedemail.com: domain of 4504.82.61b040000be9032.f3f0ba853c327a68865d9a74fe2c3ba4@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.61b040000be9032.f3f0ba853c327a68865d9a74fe2c3ba4@email-od.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796708923;
	b=cwTUVLevYaOO567KNcyh0hThsqqF8P3ixvuaL5gogTMR+SN+Rr3aPiAv+/bdf99LDfnUzb
	SDhu81yboxtKTVG84SDRWuIRpIG9Nne4wlViXuRAvtynH4Xj1lNWnUMM80pPEnkMla5f+H
	N9q8mK3tnah6GC6MNi47CVNCUDZN/kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796708923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ohMmi907JYugWjOy157q6ya0ZYbDspq2f/+TL0c8zpA=;
	b=F/sI1mB+ZobLWLIGBYIYSNQaoKuEmcXUnG8HXWUyfChLLP//QfGhSHN4Iqmb0JcrTxyMKg
	ayjtmlTaTHlxCEfFjuuc+DOKD6T8XZBhUotCoyAA+VvKU+DC0gTJv+RvzP2VuffN78L6Yn
	tkE+wdblx/hR19DG4BqqYFsUNq8A5QM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=email-od.com header.s=dkim header.b=ihLVI7B3;
	spf=pass (imf13.hostedemail.com: domain of 4504.82.61b040000be9032.f3f0ba853c327a68865d9a74fe2c3ba4@email-od.com designates 142.0.186.134 as permitted sender) smtp.mailfrom=4504.82.61b040000be9032.f3f0ba853c327a68865d9a74fe2c3ba4@email-od.com;
	dmarc=none
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796708923; x=1799300923;
	h=content-transfer-encoding:content-type:in-reply-to:content-language:references:cc:to:subject:from:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=ohMmi907JYugWjOy157q6ya0ZYbDspq2f/+TL0c8zpA=;
	b=ihLVI7B3nmM9dKYw0kgWfYRedEbIxpDeUsSdWUD6N0aweSR5TG13OidU0JiaXc6s+yHAo10esKGLho4gX3akoq2G13ETbUJNPWKFIr89RpANrq5p5fOfvXqcW3eH/Y13humXMDnIgq2k+zkidihvKDEFiCWj8XZdGPF1iao9mlw=
X-Thread-Info: NDUwNC4xMi42MWIwNDAwMDBiZTkwMzIubGludXgtbW09a3ZhY2sub3Jn
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 9D9932CE0477;
	Tue,  8 Dec 2026 00:48:35 -0500 (EST)
Message-ID: <5c8bc905-601a-4deb-9d75-cd67b58a7b98@nalramli.com>
Date: Tue, 8 Dec 2026 00:48:35 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Nabil S. Alramli" <dev@nalramli.com>
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: "David Hildenbrand (Arm)" <david@kernel.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 kees@kernel.org, akpm@linux-foundation.org, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
 <2feb1e8b-792c-4696-9321-b4b1ec9ebf0a@kernel.org>
Content-Language: en-US
In-Reply-To: <2feb1e8b-792c-4696-9321-b4b1ec9ebf0a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 023B920008
X-Stat-Signature: whkq7n3es76ouka4ixxay8heyt4971wy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796708922-404280
X-HE-Meta: U2FsdGVkX1/aP3gPUzD4wzDNd9exoaXFneaMBHfigf/sAcGMpSI93ZUen4v7bSOTkLk5H3meFk9hcDSGy8fTabEI3MtG4E02/6zkvzkSn0DrdNXlCxECNPAvg83zrFuacwGyys5riaetmc/ch1irZqlfZ9lZu1F89p+/yk6nrxDVG32rSoZraCXBsZ0CbJypsNxwUIp4I6cSkdou8phoVMytScsx0IQNAAj1n3WPGGazUXysNgZLpfjF+YRqAPTR4KTiYFbGLMJKA5dkbrF/ry9jb+tdaMFCQXrZZUXCAVC7ZSZi0uK84yR9qIbAHC3iQkPxip/IyqKk21zO6HyqfCzU6B5ya5xK2frWxu8/pEeXInJck98G3CZs5Hhh7caYPu6RdE0H6HekA6IM9guufNuTTwqfS8FQ+QWDpGPJ2v75UU5PLLBuBv+PD6526BekpSFJq1dIn6jLEaVmukhYT8RJVRCzShi7MwVKipdEVFzMpV1wpsawxizOpAj5TKThILfLt92dD2AktrC9hn53IVzgwuLhoWfIAzRefNXCUJb25XKtYLbz6FOdQ0cRUMu+EF35xEcWKDcIgT6Jl46Sko4VZ5NPzJVoXUKFlal8PQAloPP+UcSlar5mwSRNZlS1mkIZSPegUWVgC2kBYTRGZcY+9BgkhrX3wlPl7NWw6/J8w7D1mi7iBYgGB4bxETsunVpyo//hcyRR5C4U4Uhfuz8rJsstwODonNGews+9AWGmcBUJRdxqw0LjdzdbZuoq5hdiFDQsrJwJ1iIvJktOdNA8SRJN+cvJOSD88S60L6QN3nw9y10NRsVcKsQVIjBUv/basuwEyX3H66azaOhh2EdRGSajPobQRUjbdjQe6eUXcpiRxIy5BIao6NaeWqL/JH9GMjFakm0WdMtMMMAxQ7LUk083ZD0TDsQuJpdkjMFofK3khr4ieEnRL3+q9RnoFGapFqwg6UntqL1m6Iu
 h1VMRas0
 SCAEVwKPHXBxcCSPGUoAIpzyrfAzLwikhsRhAgwdFBiNeuZ/YDO8bwgdcgP+4Y/9Y6v7se9BwR0uFWYmuHaGT2JN1Iw4KtEOlE/i5TadPN9QrEzBIS2mxFBrY98ryb1EteooYT4D68O9eClJPkKlRRSEkj1zSFgSTDSo1U/G7QDuIJ7pGJ7Y38gp2+1p+aTkYh0NLYeFMp/bErmjPoLlerPTkIGp+7LN1u0PoYpgbdzCyqbRGIUQDtoqP0hntB3/Mt2BTO7a3MITBQz9+EoF2xArtz480bcDHVRRiBrIOPI4HHBQxRRFoiuwfZVkXKjzB8shDZcgR1TT1v6R66ncL422z1nauYeWxIflqx8gcRy272chKFZAOU/THIpG686fmSoet7Y1mHHndcTeR2uaozBK3z6SIwh1MnT2tnIih+7nKNXnVR9qkZ6dbPgHslvaK58KNYIpjAn518W17ek4X2Ya9+PLIZrXaSNYpO0rXmFI4vcXZZoZ6R+wlrWshMfbazK5F3q69pCpvvNOFye2V5ra8O7w9cYTUE30D9fMWkXAGEb7qTJFEe2CwelzDx8LpPMg/T+LpUs/53+ODXa//XQViGKh+I4LT/HbuVjnMAIVwYBQ12I3p01m9WRCMUcN4g8OTwyPrk+toUIJKOKV67Trphsb47Na1TPa6n+0HIwCyv5Vi+Q0jBU/GIAXquj01ESKKR3OUrPdKxQMW2XQ1j+XpvWfb55FCO4pl/f0VsaEACEjJOGC46Fnt6kWd6mC+i702xjkwdyEfSqTk3Ojjk/04d/Q0zkKvLdJLPH1M50EElTU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 04:23, David Hildenbrand (Arm) wrote:

>> This is a request for comment on a patch that adds two new advices for
>> fadvise to allow a userspace application to pin certain pages in the cache.
> Isn't this something that cache_ext would solve?
>
> https://lpc.events/event/19/contributions/2165/

Hi David,

Thank you for your feedback. I was not aware of cache_ext, so I reviewed
the paper and I am reading up on it more.

The cache_ext paper mentions fadvise hints not working as expected as a
motivation for their approach. By Utilizing the new fadvise hints in the
patch, we eliminate the frustration of the older hints not working.

The cache_ext API is bpf, so in order to set the policy the applications
would have to run a bpf program, directly manage folios, maintain their
state information, and make eviction decisions. That is not needed with
this patch. Since userspace programs natively interact with file offsets
and sizes, rather than folios, the kernel patch approach might be more
intuitive for the simple use case of keeping pages pinned in the cache.

Furthermore, cache_ext is more of a callback model, where the kernel
notifies bpf of events such as pages being added or needing to be
evicted. On the other hand, this patch allows the application to inform
the kernel proactively of pages to load and unload. This would remove
the need to execute the bpf eviction logic under memory pressure, the
kernel can make the decisions immediately.

In your opinion, could there be room for cache_ext and this patch to co-
exist? For simple use cases, an application can use the fadvise hints
directly, and for more complex scenarios they can go with the bpf route?


