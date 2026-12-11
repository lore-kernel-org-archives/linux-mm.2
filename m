Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13221606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTbtTC/9
Received: by kanga.kvack.org (Postfix)
	id E135A6B05BA; Fri, 11 Dec 2026 12:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE9D36B05BB; Fri, 11 Dec 2026 12:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFFE26B05BC; Fri, 11 Dec 2026 12:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A63156B05BA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:22:23 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8E92CA8820
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:22:22 +0000 (UTC)
X-FDA: 85532370924.14.1045EE2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id CB9BC180014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:22:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WTbtTC/9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009740;
	b=W3ca/9ifSfg7P4jgsOzMaaoeGShJ/CVcixFMUh6cHwsUuxN7AvlM8ZFzeYrXBMsUjdouu7
	qz1w1mZ/TVis0T1F7n+3b6AKqeS8TGGFW5viiW3Dz+SDokQRR/brqNJt1NBXKcEO9RzKzD
	QPZnD8iu2cjKFmGvLpZ4rsv3HWM760s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ypTTwLUXe9dSP9uH4HxgClUahjo5L10YJLB/yUbI6aQ=;
	b=8ABShzu1QxhLuP4crXxHpn4cwf4Dew+mHZ4g3Nfn6wsM58GGaO7z/Scd1F4JMGzxWWudfk
	YjQDZGUYBh6Eiiecnc3GdZPLYl0DgQXuukPGzhNTjV/5AulOXgrfGhkYAYkqqHvp42wVLz
	/Elr5mUZsLBpXzDYvbHbwY01gtpGdQk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="WTbtTC/9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C79760CC0;
	Fri, 11 Dec 2026 17:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3351F01563;
	Fri, 11 Dec 2026 17:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009740;
	bh=ypTTwLUXe9dSP9uH4HxgClUahjo5L10YJLB/yUbI6aQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WTbtTC/9tZ1S4gR+ah1X675OuNRJUdG329hi5LCe1wCE5tMc/ZcZBqLyS5IUhLB8Y
	 9WNpVhqgaQiM0V9aCjh1WQWnB1xDTnvWMdZ9vnPKPE0AcU4rJvJt0f/TQPEOMVo8KF
	 K0Pkp6Si8yeCm2EPwegsRkQfiCP7Kekzau8S5BMuvpB+r25Q4VLOKh9KHjRatheYfg
	 yP5fsHVGfF7KPLnUl1kftF8ovWIg70bc2H2TfHSQ5107Uey3WO1Voeeo1RyKmsK9fc
	 +7JXpXMoMAfXAXJ1VSnIxmAfl3gjpXLzw0tIAdTw+JFqhg7Wafd8Ebjhvfw6JGC0Dc
	 8y+mbEWUsE19g==
Message-ID: <b94d0f73-fec8-437f-933a-e9589f2f3b67@kernel.org>
Date: Fri, 11 Dec 2026 18:22:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: "Nabil S. Alramli" <dev@nalramli.com>, mingo@redhat.com,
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
 <5c8bc905-601a-4deb-9d75-cd67b58a7b98@nalramli.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <5c8bc905-601a-4deb-9d75-cd67b58a7b98@nalramli.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: CB9BC180014
X-Stat-Signature: s45586kb6obu3f1wrpgirdoewd4otkmc
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797009740-632226
X-HE-Meta: U2FsdGVkX1+cgD7VpCKtzZ41DfTUTzCr2EqpLTpswKPR62lW+yQ3+sT9LzA8F5YZvTkT2ud8Qh73bvlyDUaC3ERPhzPOoLqlfvhuaj+yozoVvTwZ0k1DuarZOBtOGElc8WPCNS82hoQYYIUDphffQGv7xnXTHTucx8IiTjxo6NTzlJbarJrB75tVC5wAyWWHEBhUDd17guFD3yi/rfvQZ6DFuz5IukdqEp3pV3rLn70FFcVfbSLMHcR2mEjdqyapentKcXmZ8ABVhe258Eb0bk6dfpBqZsh8seccqcNLmImqbPaVOGlQpbKXumj1mdLbfckqOShDoEXlU706HPsBjTLmFvC4DBnMogEKMzBuh1r1XRknYkdmSI5pB0GMKDKCtZvT1gdkCwvUBmZgBa5GEjcGCNn4hWdhek6YpVVC7y3SHRIZbb7xtkWRZF4yrluty8YJOjQ1gs8/Vwzln67C2cS/jeCu4rsvZDQSHQ4pLm/AHZAShiGzxnd5VzD43kelIgBfmNXiDUctCPp2R9ld4fZ4zgUS1KgRjaQY4hRqBuF07gkKEsmUnHRtFQT3X+3FQsptsln8a0lTReJjUAZ1sG/mVGEHMtPpJ0YzTvi0JAC5MbbwaZ+n4n6gVYQYzGp9XSH0pBGUudS0melGe7u+fZTPTtmOVzsFKK1saWhGpxN6isroTZJ37+lNYj46/8Gr3HZOwq9zgUrUrN7TExI+vgTp0L5DxM+N8KEDKlxvA7ccUL28HrgUsfXS8uorKeQVP4WoE1pDQgtl02V+hnc1FsRGAfuoXs3CC2N7z8whDpe6XTkCt/SD657JGkdUKLaDARTSAFT5AmTTBqAuWwgwU3uULF2B55UdrdgS/mJiN9PqNLdpHwshlIT9WyLk0Yhu8qpmTlgnu+gZt0ZMjmAy0DkFd2cQ7+9H3c7rIWePC55u53AGEMPbOnYh23FfDegFslJwprdfRlAa/kUt1ox
 opVRMMJV
 M6xFK8pes49HPctZp0ogMT1dOmUN6OYlCMW0ktc5HnY8Btx2nmKrVEqQdqSDdf0XWW4PtuqHBXQiYEBNpe9R7fHPqUSeFcFqrukfn/iV/5HQiGSOckL3hDjXRnwPqSsguta5SxALHK6yO/poTAty5z7bMelRTElF1YvmgcfB2yGPMXM3p2HX5amXBOxeAIYNadUdV0c30cTLYWWA/2PWat2hdF764sVXSAH9Nu9vnyf7o2A5uGarNuoZ5szkjsd+BFRc3VcIpGRrJQarC/gmxQur+DrkqPQuxVu6ZvBNAcKV+6GgDlp/erYB9IFhqDd5XlAYkYjKp/fjV5O8d1rV5R8xhDd3QonrmvZWdmSXw7aQ/OFJyEdL6BY4QzfkuqOdLJ8doKKSDK7jNe8H5uNXdeYtfWpxidbk68/oiBHeqFiDWDr0qffCaKIWtE+E3TIFRVsfNUyDzP6Yl8L/smUK1bfnW4IZ2ZKVUjPZvluUZgzPxa8UZA7p7YUdcjwwbsKAVBjmAX7fA65U6EMQ2kzKoxMQB+CAHZd1k67J9h9xMswYjZKDV1qAKg1fcSehcM0A0r7nJQUEQ5ITwfrAGZkZoNEZyHSpBPhg8HHnKEiZgmh34eIQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 06:48, Nabil S. Alramli wrote:
> On 12/7/26 04:23, David Hildenbrand (Arm) wrote:
> 
>>> This is a request for comment on a patch that adds two new advices for
>>> fadvise to allow a userspace application to pin certain pages in the cache.
>> Isn't this something that cache_ext would solve?
>>
>> https://lpc.events/event/19/contributions/2165/
> 
> Hi David,
> 
> Thank you for your feedback. I was not aware of cache_ext, so I reviewed
> the paper and I am reading up on it more.
> 
> The cache_ext paper mentions fadvise hints not working as expected as a
> motivation for their approach. By Utilizing the new fadvise hints in the
> patch, we eliminate the frustration of the older hints not working.
> 
> The cache_ext API is bpf, so in order to set the policy the applications
> would have to run a bpf program, directly manage folios, maintain their
> state information, and make eviction decisions. That is not needed with
> this patch. Since userspace programs natively interact with file offsets
> and sizes, rather than folios, the kernel patch approach might be more
> intuitive for the simple use case of keeping pages pinned in the cache.
> 
> Furthermore, cache_ext is more of a callback model, where the kernel
> notifies bpf of events such as pages being added or needing to be
> evicted. On the other hand, this patch allows the application to inform
> the kernel proactively of pages to load and unload. This would remove
> the need to execute the bpf eviction logic under memory pressure, the
> kernel can make the decisions immediately.
> 
> In your opinion, could there be room for cache_ext and this patch to co-
> exist? For simple use cases, an application can use the fadvise hints
> directly, and for more complex scenarios they can go with the bpf route?

I don't think we want more bells and whistles if we get the cache_ext stuff. And
my impression after the last discussions was that getting cache_ext into the
kernel looks promising.

-- 
Cheers,

David

