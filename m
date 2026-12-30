Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05439606A685
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISiOMMgI
Received: by kanga.kvack.org (Postfix)
	id 68BD26B05D0; Wed, 30 Dec 2026 14:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 662216B05D2; Wed, 30 Dec 2026 14:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 579AC6B05D7; Wed, 30 Dec 2026 14:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7EF486B05D0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:57:05 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E9E07A0002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:57:03 +0000 (UTC)
X-FDA: 85601707926.23.2CF8257
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 336AA1C0013
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:57:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ISiOMMgI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660622;
	b=z+PpSvmQqn9AYrFldwNukwRoB/SQud4bm+PxHJXjSLbkmHU9upgO2KKvPzq7TstUlIBatK
	AaY/in3pg1IlnB4ZXG4kqQxGr8cI+BOowFMqS9UvpAmwJxUXUKTjXgk1JDjAuG7cp3jaPc
	s0hg9G1SAC3iXG0B2ondyb7xWYCivBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ppft7lYvQ6pd8zSclWdEjhlyvIqwoi72copIdXLxNZc=;
	b=mC2esnbg7g8LybP39MI2WbiZROldkcWHnhi8bILxFjde1SY5xJON/vUyp4ekY4CnBHRUDY
	jabuAWl+Ad0ChmuZY4ocqnYjgA7zVXoRr+kWR+CE3wKyvSdDQ+nA1fgd/4mPPNJVHovqZr
	V7OXBMXRQBewxd4ZSi9fxnWKC06mdvg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ISiOMMgI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6607F60546;
	Wed, 30 Dec 2026 19:57:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5D91F000DA;
	Wed, 30 Dec 2026 19:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660621;
	bh=ppft7lYvQ6pd8zSclWdEjhlyvIqwoi72copIdXLxNZc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ISiOMMgIAclXPetzyECUZIT3axKZHNn74S7O7abUERrbUvGTOQaCdIuCTRJROdC6G
	 C+13c1EUVthRg7gJnMd5Kq4kgCccC0U5/uYk71zc+0LcnIXDrBGw1csRlplLGwX8ug
	 F9W04wXjhF2KHjFRhqcaKgUevIrp7xK/WO6hSgz3gyCVPUXFLZh1JYTjhZkhlAel9D
	 kBTl49nOrSiPD+esYqZ2bYj73IdMSIvYtghWPl26nZJxP+6nujAArKlo6pcZ/x9P/j
	 ooRlkPJzU/bBjTiM12pHHkYAaIZSxLHR0NqGtDpkJQA8cAxDZXZp5qYz6jWO0s2uF+
	 P2MEQs7v6uicQ==
Message-ID: <4967f99f-4fb6-4881-ad51-ce24b0a691a8@kernel.org>
Date: Wed, 30 Dec 2026 20:56:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/ksm: use u64 for CPU time accounting in
 scan_time_advisor()
To: Hui Zhu <hui.zhu@linux.dev>, Xu Xin <xu.xin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Stefan Roesch <shr@devkernel.io>,
 linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <20261230085430.101682-1-hui.zhu@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230085430.101682-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dhbwyksotonuci3idbk3b1u8wyosy7nd
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 336AA1C0013
X-HE-Tag: 1798660622-401317
X-HE-Meta: U2FsdGVkX1/BIzfRsbTPT2FNyNdF6wskwTcaImod8PGDlESYeyy3kSNHIxs81ECIqy4aUEUpJUzmDY79XdKZ2W4Y68fxjntnGOzHU94jAfiObyCRx/JuklSvW5rkeMPoBFfUORzTKvpgWR/BBFaeqzG6aZeMha2UuITM37yz3UjG6gqY2gI+I5KIPGKmwN0fGyJq95RMFKgpwPWAdrud4cXbxJ937N5KzHhtSv3Io/d3F1sX5ryDDV9Q2fugPLf7eNuzm4kOLr4J23D0BIIZxW0C+J9MhDJtqk/2eGd8kYyLjuViQA5Nc1iYJoVHDUaqXq33x1LlKAKnoDc8lTGc7ZYGC12+7omW5lflAXPyixjUjB5qHcAq4uj77Lk2HBpFg7ruBYgueWmqG/9oO7EAz2PBh2HnNLr0AylHxXnvPjsB8Z/GNWxFSFmjylxiPNJ1tKXU0931OBQbcOi6NVg8QZV3+zVP7MdFxpefmvOp6DilvlLB0Vclt0zVfY5ycu4N8Q9cjjsyCx5ORsO9bz41mgRtJRsJUSTNmVgavvglidkJ59ikhvNH4Mb54MKEP9VPG0XdvzbLOnxgWghELDRjwL1gN3RhUNvs2qow0y0DK1kN9PlWwBli9KVbh+epJQ3zt8URTEzEeJYHz1IKCIIMtPXSQ/zOsAWbApFJxNIrDI9+v4ZYsLlSVX8ee8Y3fAqFPhpzEKb/aYz0mXSb472Z2i+1KTY2934gDsVTCKuaMfd35hbWQ5ZRfnBitnSHuLouiZk8yaSlkLMEDUtawrNrtZNR/W0KEiTXwi1HDZ+15L7Yv/5+d8fijghy4v4/p7H4G/sDXaVHt8ovo85QoXPi002h0nD6nu7P96D0TGOGE2JLCJotTxxrgsYcWaB9adDdNgb7/3btjpz+7sz+0tDRk1iTllty9ID9EaeF3ex23SyvmQOKnMy4WzjenQdGAbeXti1kVrclh1RObpFhcv5
 QH8f4Nkk
 ZoAId29wnetqZxTX4CfjEjdCUVgLV0+UVDMOaDTyU/fsMVWSOTKj1KenyLVbZTdW7sfaLxh4hyJE0nNBjnnE0R9QgwSBZdcfLRjuyOj5JnCeYE7G4uu/kPC05iiQ6b7sIwgVQislVAE+hN0pseDxlaSJbprFbn6VBT8LD9W7szkDfHkNz90QS3etBygox7rym5l4ywGPBMq6U5MPNG23Qc6F5z+PSZs/vxxZbfw9qxFmWftEQEEjv8n3r68nEJzhHB6k7GV9t+jHlgfiKUlLVgqW9qb4A9whYyDYCRIGmaKn7RFsX3clXWrQIvcMPDHCt+y3WAo3XoFvZKmJw0lBOU5Ik3TWhfcjfgfFTjxkrIy9rCul9mrcVp2P98TSR8HICF9UO/L8aY9gCHXTe9g2Sqd7p/Iox3AyCK1bVzHeMxdAMW47qJLs13Rn65gcAFopp6xpJnbEjvfKhkNiPpaJ+KNg67YgS+AiklK6FJLRiCZpkD1pLB/tvjgNJgbmOHLTNPNGCPoDELbbTr8jn5KpAlmnWAGNdfVvfXchdyFEgaJQUff4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 09:54, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> task_sched_runtime() returns u64 and advisor_ctx.cpu_time is stored as
> u64, but the cpu_time, cpu_time_diff and cpu_time_diff_ms locals are
> unsigned long. On 32-bit platforms this truncates the runtime to 32
> bits, so it wraps every ~4.3s of accumulated ksmd CPU. The diff is
> usually correct (both ends are consistently truncated), but it corrupts
> whenever a wrap boundary falls inside a scan cycle: cpu_time_diff
> balloons, collapsing per_page_cost to 1 and ksm_thread_pages_to_scan to
> KSM_ADVISOR_MIN_CPU (10).
> 
> Worst case, on a 32-bit system with the scan-time advisor enabled, the
> scan rate intermittently collapses to its minimum each time accumulated
> ksmd CPU crosses a ~4.3s boundary, starving KSM deduplication (higher
> resident memory) for that cycle and oscillating for several cycles
> before recovering.
> 
> Declare these locals as u64 to match. On 64-bit platforms, where
> unsigned long and u64 are the same width, this is a no-op: the .text
> disassembly is byte-for-byte identical before and after the change.
> 
> Fixes: 4e5fa4f5eff66 ("mm/ksm: add ksm advisor")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

