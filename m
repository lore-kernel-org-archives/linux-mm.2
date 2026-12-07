Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CF3A606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xkcpFmbD
Received: by kanga.kvack.org (Postfix)
	id 54F446B00EF; Mon,  7 Dec 2026 02:21:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D9516B05B2; Mon,  7 Dec 2026 02:21:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C7D76B05B3; Mon,  7 Dec 2026 02:21:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 171766B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:21:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8C730140815
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:21:22 +0000 (UTC)
X-FDA: 85516341204.30.A3736DB
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	by imf24.hostedemail.com (Postfix) with ESMTP id E2C9F180003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:21:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xkcpFmbD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796628080;
	b=4alHhheN3A53PKb7lVDWud+rMn3qmyfNOyGinp0cF9Di8pbiGMBCkNXF9xBDlPgyao50XP
	OSOmQU6zHzfBOY9SA932jE+1mNaYLsfmRcmwxs5R7fj7CwfIAhcRkbf9utyp5EFF3fN8lJ
	Tw2g1X4cJAhLgz6NitVN8LveAiNvZ+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796628080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O6m6pCrGDPygHpc7VM57ayEHEak/DebPxPsCFm7j7q4=;
	b=08zW2/fi4BgWV+rjTQUJuk52B9nADFOZTiBl+m/8zwMxJDraMTUlIn2w+M0EuLhLt2DJcO
	g2okLLMh/Q8LP9d4fOyK5mvlvZDcgpRshD5lpRkh91DHO8MRQec94rm8LSPk3koxbccVLf
	wcZhnDpFsZkQ+dsn/b+iTi4TmyR/LHk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xkcpFmbD;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Y03waOwVdCwNFKZGjqx5b/alDFU7tzekOOvuUEt1Dcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628075; v=1; x=1797232875;
 b=xkcpFmbDZCR9Ag0Oua4Z7stK/xyKnF5v5EsTeojanKzghtr/tKc8Ec4bVYGfipls9r8CjUXK
 ulh6ZtLgrFo1fSrVwOmv7Gp4NODDFPIbR5F+USPomJln8FFZXl8t8v3igbptwjGus9EyGyfvtuy
 Di7dOPTKWzgCYX23/cXjziFw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 724d165c3a4c7008;
	Mon, 07 Dec 2026 07:21:15 +0000
X-Mizu-Trace-ID: 724d165c3a4c7008
X-Migadu-Flow: FLOW_OUT
Message-ID: <66e1c3a2-cc25-40cb-acdb-e44f0bd9f8dc@linux.dev>
Date: Mon, 7 Dec 2026 15:21:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] mm/sparse-vmemmap: align page-table helpers with
 core MM
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-3-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iuzz49fmc9i1qdcqbn1iztmirsssmdmo
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E2C9F180003
X-HE-Tag: 1796628078-154686
X-HE-Meta: U2FsdGVkX1/ilh5HhtUaEnTLK8Xj3oaxXcXBQNPM/n9FLWIJz4hjbzeltG1NQ+wVEPWCyJMenskWKmh+9v2VJZNhA5E2Pc5WeQpbq2F+Hf+fFLOzhgYpXENJp0bKeTjL368ZLssWJRLdzlP/X3ffVF8BkaPxB4+a4Y66NukNpivOe4Ghv1hgu+vlPqAFSaE3iHVnpK2ycMbjzDMIQ84GTMu8524DzGBWQidAq5zZFareQlwyyFVz0ZkHdJbqwwhtV1nS5fohPkYLDJnslUJsws0Y384gaJ23zL12kISmFX+sPRU9ghxEo2sehZaNRN1E7Kq5xx9VL3ONJz7iYdtFCL8Qx5GyTuoo1lif+2f9ho2s5wIqlD4oIecHOAa+FAL1WukfDaQ9mOarmCK9N+t53hUhGOrRqKyYn40y5DylaFYjsgShQ/SdiUs0UBryg8tHvab9PZKtiByQ1SGotG/uUYYOWCYLo7e465SYpbd1qFgeh47hxXgUy49xfqz1Dmnjl1/OOVCtWinhAFVb+zDum9nE9o6I1/Sy/MkCm+AD37TqGaG2zrOKJvubJqtqPD41c3NSt+rp1ugXdnpu2oNcJ17yNB1bM05CupMxhTFhcA9oEoRpUql+PggOeCnYas8xX5Pwe5BYbkzFdu9rCdeH4JtCKRCudtwN6vCTivtNxQRvkDQ6Z/b7e3a8L2I2hIQYT89RAtCAbqcQ7I+/iFUTJZSLbN8QLd0WqG9X+vvi9O7oow+RzIh10xIXFrK7Z3R6J3oYUD0/PeHIrI+xmKzsXXlj9GYOpsTCU4bbe3qSwSlNpfygykkh2GaoWNnwq1Aj1PUhrHfLVrWGJax3dMzHn9aYLhfp6cI2fty9Y1togH9KlD8Zhl9EXOs819nJu5z4rfc3kZrX+ozbXWf7OVJdt5AByEqMXiGX9i40COZkcTM98VgHqCACpK+SK2S6qqsJAaORD/yE0mwYP9aBAaK
 EQucfrZC
 6gf9g8ZLNS1+Gld2JbAroHF/FBIeQ86GPAVFEkfaP+wpIQIr+FOXUbZ8TtywPeSNsEBDDuV/G0tjOjlnL429GBuiW7A8PSm4cUTGiUVapBb9fjIrUfm25QDnSnIi5fxxqSc+lL5r/9H2JwOdozBjwVn7CYdAFnyDLK6cvnbozMEuSflYxOCUU9tDv51+Z2N1HnGSn+4mH11y776FYZuUfMZyrIXipGrfX2XZ6JE7oMBVo+QFbhCHu2IQIhZIBL8ug277XgyfXntihpcoj2PGTHizceOjRQAQL3ch//rLNeAsMivvomLXOjhGTfI/ThQyDITI1KU0AdzXkR+l9RBprAiG7ehudZhFp8NqY1rh0flQVf9ympXUsor2IJDeheiH9bLOWP7XH9l6eGADXRFIBQa9NgNPtnJ7JnIKPXeLD31XcSBt+kHQSqQA6y+Db15+XTMg2ErI5ffLk8yBjFKuKjBo5KU0DGrPa9O0JvMMK+f78gVRsyZFOEaHZgrQTXHNAfUlvYbCah8hfWNwES6/JSDxMImDvOOfrYXEGQJcSM2USPHGfqZTpqbI+tBgW+RqYPgXmPyTl43EXJRsTbKWNGa4Mn8HxM6ioRhJLLmN4fM44QbC1P0C4O6Dbdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Core MM page-table allocators take a parent entry and address and return
> the next-level entry. The sparse-vmemmap helpers instead return the entry
> they just populated, leaving the following helper to derive the next
> level.
> 
> Make each intermediate helper take the entry it populates and return the
> next-level entry, matching the core MM convention. No functional change
> is intended.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 80 +++++++++++++++++++++------------------------
>   1 file changed, 37 insertions(+), 43 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


