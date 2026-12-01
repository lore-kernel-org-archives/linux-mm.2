Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76421606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBpP2/0N
Received: by kanga.kvack.org (Postfix)
	id 99A056B05B4; Tue,  1 Dec 2026 04:37:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9722F6B05B5; Tue,  1 Dec 2026 04:37:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 887626B05B6; Tue,  1 Dec 2026 04:37:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F6036B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:37:24 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D27E9140DB7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:37:23 +0000 (UTC)
X-FDA: 85494911166.05.97608F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1BBF14000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:37:21 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BBpP2/0N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796117842;
	b=Vd9tiRyZOvSpYjhJLK64xvb8BsCpoUd1+OTQbtPy4u71j25MF98SME60ayvMPk/RZh+JCn
	rZXNkDXOgOLbVSFvpdjBQuY+dePdP84pFt+aPwyzIGHrefLRrNLvOHm19X5naChcvu//4K
	uDTCP7XLruLZt8146c7REeIs2oec8P8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796117842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I2SYVqF6R5cBbd8JKjJZGG3Nrb3BDYDXQF2kv8gVnF8=;
	b=F2ID2ScypFNp5anOU1VCG06YAAFPfgK1BGNkGn1rIAMu/u2E9OI0cOjj1P98URL06TSYk+
	T3eY8/n8Oorq74/elyCDTiEOukoxhGqG4j1Zl//JmA852cKyJ6jaCsvvwS6YldSnMZeNxT
	zKC5oe2HFRTeRB3PNKd5VooJGruPPfU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BBpP2/0N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A88C862138;
	Tue,  1 Dec 2026 09:37:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB511F00893;
	Tue,  1 Dec 2026 09:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117841;
	bh=I2SYVqF6R5cBbd8JKjJZGG3Nrb3BDYDXQF2kv8gVnF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BBpP2/0NMeuxce6KtHKhTZvtCHGOwYYsMpcss3/q2qVZ+YQj4aM5ySFOey1FmWxLY
	 ZcD+50nPhhEteZFVh2JgMxROj7q4IMcduh1Prnnq4u5AFQAg4cijeZp2Bg/03gGyVg
	 GqExwcJNrFcehQTjQk78gX6IIijNgJ/XMqXDdqNvjQOjIFBdtYdQ6LLF0bOm9ZTDSr
	 JZNK4ZQxT8rYRBWLZtAH36U3OmblT6EtkgMSbAt/yfLf+dffHr5lIHfIU868SL6h23
	 Caa4+7/qxim3Y6uXItd9EG/3IFvhY7Jm9v6OEJiAGnCAdfKcREL7JNc/UC3/NTIsM+
	 4KOwtTy2pDqDg==
Message-ID: <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
Date: Tue, 1 Dec 2026 10:37:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
To: "Michael S. Tsirkin" <mst@redhat.com>,
 "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>,
 Dan Williams <dan.j.williams@intel.com>, Dave Hansen
 <dave.hansen@intel.com>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 Luiz Capitulino <lcapitulino@redhat.com>,
 Matthew Wilcox <willy@infradead.org>, Michal Hocko <mhocko@kernel.org>,
 Nitesh Narayan Lal <nitesh@redhat.com>, Oscar Salvador <osalvador@suse.de>,
 Pankaj Gupta <pagupta@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
 Wei Wang <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>,
 wei qi <weiqi4@huawei.com>, Len Brown <lenb@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Mel Gorman <mgorman@techsingularity.net>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Duyck <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130155348-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1BBF14000C
X-Stat-Signature: ucq6mfezzzgj1nmurtzqjs6y8mr9cp6b
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796117841-800161
X-HE-Meta: U2FsdGVkX19cZysLigsLZw0Xn/0FOEXMCjve22Dvyd0HBJurz3ol00yiMy2Jj1k3TmKjUHeWti0bV1/6oOfDSHBMZ15IaCElsmoOZTyqRQ61ZIHk4o5bAzJUmQVAmKDMtfkXCWnZu7UR8tIAqD17tqFctBZyNeKBYKkTuf9r5KcTneyon3JYlPAiDz8iuXa31ahV8pdbVcBu8ETVoPC86IbNqz6eSEEzxgZjdRd2ywCVkewcyt0BKPGasBKwfSo8gnMMX8A0ZIRLALkKbDf8PoekflWpz9r6gkSCwCKh+3J1TL4dGww3FQoEOGwef4F2EFNMfEVVQZkS5TfsvzP5sBFkSZSoCQihhSgCmMKjvMCe9iIAyeLqlUY+IMLVBboK8uniXfS17C8KysMTfx9+1mwhVrYS3QvS4UdkFly9tZP0IHW2yOCjqAZ0Jw0I8B21NkMp98WiS5fuBk1/swr1aJ1Un/pP7DB2AC8lFmcUvQ7ZmnI61YmlzY/DQFLhe6Rhn75LJtdYpmjY00dOW1iXXvutMYHcwrUxtj/AvniAwyZoSvNREq6MSX4Y3/pNczL/s5JprxurIRFZAJ1Hkn40uJhqBpkXGJegUraMmSVik8Bkqb2hhkj0C7dUdKXqJ8yR+K724FtmulT8WitssR0nl+WpdwVQcasqCFSbIL49rgG37YCGGDpTxbAsBjmw2gsmSPRZu7qf2wTcxm2bx0d5FqmLX99N//wIHReqXGC5ltwW6gaq+VCTY9ZOREktCdXsL3uLXb10hEwuo6t8D5xnkHv1RtMBWZ3lBKEq3R821UGoqW/3QCoBapVaLes9qJ3mA+Puwfd/1MTKwRHne0Bscjj45INfWKZp3+oHN5JXPmmSz1ziqCZDtyRz/2aRiAxE2AjOIecJij0Mt5oWRJx5mghaMQ3XyKWkOHMMCPzgLZzpcCoy3k5yWNrSGyjsB39GZSGz9aIHn022ZcnFtvd
 qurQCwGe
 6GAEWKIphkBiYj/X7J2x3z0ZMxi83wGtH2BB4C7/YzjdT8p1iIFLiQqg+496NN33ghdB1uwMRNZpD8/hkR5QsoVZDjlPY8RECjfR99cBEH4Sn6d2FubFhplYxYzJXllQTyIO5M9lcgZnjR8GGj7G7J+ErrY6vgDneNzl1M3AZHNtK84RLW+7mPEMIsw3SRzYNf1i4PZPW/nRvmmcY5DhteAbLijUMs8+wfjQwwO3U3XfMB7Yb47epo/99XAJxSCQMA6btTWCW6uBcOD0i09NbZ6sbHv2dPpVaDXpcsRIKhN5kq0S2FtUK/RdZwBSOfIJdiG1T7Ykvk7OUBDQELtgd2qtja7AA6Ta5VZwtiaYxBTw482UicZyWVBSRj/fm6VOnGdLt6+QA3UNTSpqiGLrDmHmkKF1hhW9jV0rKYTHuO7Kh5tArNjo6bGhQ8NRBTM4LJ0ITpxlSsZ/IIs99PL10hkjp1kW4IJRt20Z2lx20FLM5fd7xJgZGPptYE1U72ZjkboJQAhkm3IqUV0sruxY5MLR3xoFcjHFWc27d4yktJPCfQ4mTujyKwg8yO44aeFUtIT1KbzoAMevjY0MpalCNXQJTekZ/If6qB/X17au9jRn+vwn5yMjJeSonW07apEl4dEkzY6ZsuLXtm+CKSCkWHgX6kw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 21:54, Michael S. Tsirkin wrote:
> On Mon, Nov 30, 2026 at 07:48:25PM +0100, Rafael J. Wysocki (Intel) wrote:
>> On Mon, Nov 30, 2026 at 6:03 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>>>
>>> Free buddy pages are excluded from the hibernation image, but the struct
>>> page entries containing their PG_reported flags are saved.  If
>>> PG_reported is set, then after resume, page reporting will never report
>>> these pages. But this is wrong: the restore kernel may have written to
>>> these free pages while loading the image.
>>
>> Why would that matter?
>>
>> The image kernel will still regard those pages as free, won't it?
> 
> Well there's presumably a point to reporting right?  Specifically, I'm
> using it to free up host memory.  Currently, the host will not free this
> memory, and it could.

Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
someone run into an actual problem with this?

-- 
Cheers,

David

