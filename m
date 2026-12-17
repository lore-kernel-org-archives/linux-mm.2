Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43CEE606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOJbD+E+
Received: by kanga.kvack.org (Postfix)
	id 1B98E6B05C5; Thu, 17 Dec 2026 09:15:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A966B05C6; Thu, 17 Dec 2026 09:15:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0595C6B05C8; Thu, 17 Dec 2026 09:15:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D11CF6B05C5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:15:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 67BD414030A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:15:57 +0000 (UTC)
X-FDA: 85553673954.03.56B7BCD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id A24D580013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:15:55 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oOJbD+E+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797516955;
	b=5ODtRgiT7L43L88/iy5K2kYVCTf/0Thyy7684Xqj96iMxFyTENcPSp21qy0wbnaREVr5Zi
	ShnkgPShOkUfIxBnHsMJWKyUpzkahj970N4nmCAl0Gqw6MTjz1CI1GxdB/ch+MGq/plD5o
	a9wcF7Cwih0k5Rf4KvEPnzVecSeiSN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797516955;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Ic7LyxyVm/p7ytDZpdEwBv+VUaqAJezQBPhL2f9Ba0=;
	b=L0YwPHPtk+1GsibRNLeBy5lCl1SSyJVBwFMxjPKqrUugDw/eDYNVsfMmTOXEwcbUeVnC1D
	AcAdf+UWgpoCLfyzdX1DKFv1LahXNzHyz4D+RjXs6mNQmCS1ujSnak60IjEAu9LM5BkEWx
	yuyEzx73turVXnqCgG3xQ/QlfP93O8c=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oOJbD+E+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1FFF9625B0;
	Thu, 17 Dec 2026 14:15:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825041F00936;
	Thu, 17 Dec 2026 14:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516954;
	bh=+Ic7LyxyVm/p7ytDZpdEwBv+VUaqAJezQBPhL2f9Ba0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oOJbD+E+EgPltjOAc8CbMgIPnW8+ZMFc/70od99GnPpoXBY1OBS5sJXGu23JLHdHR
	 EXNUScsAUVqKdqbgxPpYIScVoGlusqPvy6OT2VrlcpDEi+ADfVG3DIGYxUsfBihbe3
	 B347sk4lWpSQ4rvi8oF8WzVURGbnK78iVtzPniTzBo9K3zENR/BwkT4627ryM+8Fsh
	 pN+x/xHEh8Y9GIzgXF7EGcx69yA0zcUQ9g/22sK6QDEsFxsJkHev1AUgufiJVCanm5
	 aQ2mZ0n8rgFQAOlkCP9NDBFb8mB6PzLAa5jtMSQKQEZ/ubkQ265pjpAR/O/toccFAj
	 vLWvSRY6kWVXA==
Message-ID: <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
Date: Thu, 17 Dec 2026 15:15:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log
 messages
To: Sang-Heon Jeon <ekffu200098@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>,
 kexec@lists.infradead.org, "Liam R. Howlett" <liam@infradead.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: o7fgtxg3dxx1ptqhn66qy7wqsruyyss4
X-Rspamd-Queue-Id: A24D580013
X-HE-Tag: 1797516955-335861
X-HE-Meta: U2FsdGVkX1868Lm6RFAvg4P4W0o+h/0I9yB8pBWhKnqZoFwxUXSh6diTMi0nAoqj7mHX9FUFIL9pNOhQFacmAd1FkHpDlPHTByas1EYCKID9DfFGT5gKebBtMhY2Z4wAtSm2e3ZscF9olrarbIpplPoo1Cx6SKGFBuo8YTBnrI6IGVca3AcJFifKkSk1tSP/qcroyw9Fj9S3Y6GeeO6p7gBjij8H2u1FSxJJG9W9rN0BGfgx2Z2s0MNPgABMWC8hDvLFKs/zqScmTvnvNjYEkVE3hwxzo+Bxl5YXXECEvilS39iXfDlxv76qsOg4Ry1Fio0i8L3fyysfHrNHXxWruVx2pAiMD7QgReb/i3E/JKYYzR9K2PadqXwAh93fO3Q7fR+VtNMge9nQagWQ9PRr8zW6htSrpoatcMg4dPHkknBZipG2TBgh9PzuJp5z+FJ0DYWNIYrwbOLV/fShsfWmnbWsRUWZjo4g/DyII+0DuxjmktjHYGqFNDYvNZ2wUMWga7gkEytlk9CCvgJNhstRAe5vbl41xxx1xvhR2hB6ZdvUtmZ8w+iX7OtmN1IZelbm49FB3EkkKlnsubCtKfNEVX7CRY2SINOtyORsuIHSOpbAesY9yBiF0WzaROAFTbFTot3w4MWi0k9NVMHxISfr8pvryBUHR9x1RAr/LAgAWEu72leBqh1GdPlt0fjzHx5q14VG0QYezys+iP+6agyr8atp6ytRQPGSxOrQAGQVtsWEHVEe7O1aUwOEKQDzUVVHHE6Do3cXaRGgksDQi/bkpMzIwcUwwzlg3CIOwla+zqj7DFiLCyYIFpyYGvO8wuLyeagxZUKxPOG8/uOyiQJHeXnZvM6Ws6WH4gZvATrbB+Ml31NhEzeP7+sTR8Lnuw+XBMDseo0gJHjg802FjuayW8xrnQl17h6BCPD16RddcR6Z68de+bUgeEXjwkV8E053iTi7ndF5mKw5Su1e53M
 wRsyrVnL
 FOkaAjCIoOSLD7X3eRMu8gpUF67K0pLijOi7YyUw0zfku8TZvirm6jrTKpJqfOgViFf3lTwLgdTo5IDjIxztgLMqsjDZU4nYv0QiedBsb6czSTV/JKW1sHrQSTHlgtpfYspEjE+uy3BRO0JLAsP/5wzdjbowAAM0Pxf6qqPJKN77hAAA+ehzwzGZmfs0PKUlncDfoGc7NLl/CJSDkGI3EEC6gzpKVT0dQ+jElfB2Y0XVRneIUaHo52yR5AHjck2R3ArTFMQsZ09/KLZlG/pFFk0UcOF0gOZHmeqiTdYDuIy1SDAMPhHAY8ue4PYsoGUb9hVX1k6iK0HUjr8tvSQPs7hQAiJgnfEAfej3g9vDnzA2Gb9JZY1KT3Amt0Z9LNfOg2GmBq0dHxtIsJbgadwyPAYdYybf7ziIFNqwmkS5ukHKN60oZBwIgdufXT3TabZf4r+tXfZu6G0U2VpYN9Z6/6qyJ3+p6JlhMRi/7+FQF41S06L5g/bQGyev0h0urclcqN6Ix
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:39, Sang-Heon Jeon wrote:
> Hello,
> 
> cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
> requested size, but the reserved area is rounded up to
> CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
> reserved area instead.
> 
> Patch 1 fixes the message in cma_declare_contiguous_nid().

IIUC, only patch #1 remains to be picked up, right?

I'd do that after the merge window.

-- 
Cheers,

David

