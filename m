Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F470606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiKhxsOk
Received: by kanga.kvack.org (Postfix)
	id 480906B07D3; Thu, 10 Dec 2026 06:59:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4574E6B07D5; Thu, 10 Dec 2026 06:59:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3468B6B07D6; Thu, 10 Dec 2026 06:59:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08B046B07D3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:59:41 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6020F140696
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:40 +0000 (UTC)
X-FDA: 85527928920.14.A3774FB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id A483740007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiKhxsOk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903978;
	b=ZPogDgXopJRgk3T8bb0iyhbBdhFctSBlvT5r02w/KUEmz5R91OFFmWe0jHOlvU/jwfauPk
	VCR60bS/ajhmmJ60jnYWDMtYZKNeKKc32Iyzij6UiBW6saFCUSunBxprkc8TZh5n23IBA8
	V/IZxeBmId6NjsQ7s4Y4eJjhR6W9TOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y8h4Sh5YJxzB0Z0HL6MATzOCqO5kwDUPxmi8AMko0qc=;
	b=PlDxvbZvELXyzROQPwI3PdUrDZFViKajoyEWnSX4L97XKqpfQPEs1oIBWvaF/rfupLnIuy
	JMyJue1dGEcZSNclIbgsEWsd7w3E2l0cn9kY3LN2EDp1NN/EMKLRwLnShXqN4jWEMFGOjx
	z6ZWeIGvLAnoNprNmJmWsIJdNy3bMVM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiKhxsOk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C90F6273A;
	Thu, 10 Dec 2026 11:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22951F00A22;
	Thu, 10 Dec 2026 11:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903977;
	bh=y8h4Sh5YJxzB0Z0HL6MATzOCqO5kwDUPxmi8AMko0qc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FiKhxsOksHZq7M3MkWVMWE/MhOKkj4WJQNLU+S10lStbKkX93pDUFyzBxWZUnmn3p
	 hE8wwJnn3vzJiQhBGP+SFDU1HdDNSLE8eSzDf4hQZ16Iw0xod76PUStZG4SMxPV19t
	 bvtUnZ/ZYssOv5+cneHFYViDiWFeNDsaRKm+sXL44U1vdXJVbDHhcshw8twi71JYml
	 H+tYkOIYEQwf88VoXESV+r+YyC8/dMkNn0v4CjyZKwVOrz4Ie0v0rvhIKVk+heEQIl
	 usoZv5i6JywksoAwG04+m2xjSkerB7D7Jw6ffPg5gDeOsgq38UgL0+EPkoGQ014X0V
	 3XvBbhbh0zErA==
Message-ID: <5247db72-6eae-43fa-9a9b-9ed24aef9753@kernel.org>
Date: Thu, 10 Dec 2026 12:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Avi Kivity <avi@scylladb.com>, Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
 <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4sqxnaab7d6fu54rtgjiqzdqcyo3knzx
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A483740007
X-HE-Tag: 1796903978-281443
X-HE-Meta: U2FsdGVkX188+v5Ov2WvULQoEDjeVqW01uV37GluUrjpKm4zk+bZA/4ZQgt4EnRN4SARahcedSyiRRAoRAzRotFoNLE83QrEz56ON+Rdz/em3BNhB+xLqeZYS0wllG6O+OysCbZwaFCfL3R3BUN2bNj4YcXGyLdHnoUiGi9QXgRRQfk0gIorH5lQCwWJjjmUvABPhtL73xzzZwPzG6EevcMNFYSeXRXHJY1Gwuk4gxWkeszubaVJVm9CjSEZt6Yf+7NK+sEEAXCWM0XQgT3EpwYuCWrMVGYjLxe+cFhrebudf6H+Xofj/q2xV9Gp5qn6K2xYPf+VcYvWCGSko0LxoG/aRM2xLj1vRS1uKsINswoNKvwNI+wmIgEwlamGRtvc0aEoFHIDpOtvNg1ZLQIus6toU2E7IBuM3GCa/9xpnliuR/MwUXlVhI8MbP6DGakopg6FRupjDjEgyxC9uMBPeXPybpnoVIfco7dEvCdm3I/tfplKRfYy61UNMDovUh2fVCIdfEwGOUkMwr3Dm2Lm5NNnSlb3izk+0tNCNMDYMMBSGnCGn/L+3YBMOSMdoUPahsEimgRrZLEpun5t56fHaCDQaCJHdgPXqChvTBGtT8ZtWEvvsGDgKUBtMmD1xAwsPk+CWSXCMteKbecCVq5r6Dp+zFs+tm2gPvvVUjV1CRNwvTLns/rR9Er3GuCzQkHe+MV/XaUKWSdYknNYcvIhEUJx1+A+Y06cEVVRBLo24JSty7/XB/WVKPdI0g89VI9275ro+W0i2rnLHcqlKkAuffY4MkQwkNwHF0f+Cddr0XwJbx0j5YATK3x5Tzdha5Q5f5mWpbi8woLKwEUXNxxpRdJMpZXh7dD6powgSCspYmTDA2HWIMVFja7EHpFr15ezH2bxPKRwXHANPL3Yv7grLJ7t+uHPBAwGgPIOciceWGtN1wGbg6YlDWVf1ZjNeh9rKFXvwinRzXsMo6lsg5F
 1x+8z2dC
 tcRfxXQzeSkrVsB5frTgsw577nueRWmVGJDQoR/eILJ3aESwgJeC2dUx9Nx/km0/9IGpdemzirhgbi87wUJ/F5H6FNveIsaulihMVBk/OKzhDJlvASd/fUw8/1FbpxJwVTkn0r7foKEfHJ678clsfk/6kG2abAQMme/WzJfRLZWOjA5WaMixdupxBCpNaJXT3DjoW5YF2qa7uYBaewmH1hG7VOmzdoMOVN6TSNcHDS9jMwysdeE1ULhd7bv9GAYAqkRoLK1kQyRkSr0Y6r/s18QaAxldJU6lxhH4L9ngDVtG718WvPGvg4sSzz/HF7KdpqGImlNYFYtbJeCDR+Nzg9livtUVKolUUg3wUzvUz4u3haGZuB07bNBo4G0wA5oDGpA3UxTLbkLlRdZMu0p/wFQ0qWg4tHb+yMzCxVe0lQqUm/0HNySbmq2nu7cLcEgbY4noNq0atjLU4jw9zNjDFp+to+MKowm2B3OAGCKNfuXerXV8uMSH7OquZhKq3NSPMz8RCt/+k7AjkOV4pNXKm3MyeJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:56, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:54 PM Mike Rapoport <rppt@kernel.org> wrote:
>>
>> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
>>>
>>> Ubuntu 26.04.
>>
>> It feels more like a launchpad bug to file.
>>
> 
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

You made me LOL :)

-- 
Cheers,

David

