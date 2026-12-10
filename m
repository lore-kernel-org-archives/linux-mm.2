Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1298F606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQNvDZbX
Received: by kanga.kvack.org (Postfix)
	id 392386B07D1; Thu, 10 Dec 2026 06:58:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36EF26B07D3; Thu, 10 Dec 2026 06:58:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2809C6B07D4; Thu, 10 Dec 2026 06:58:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BABBC6B07D1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:58:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 44CB21606B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:58:17 +0000 (UTC)
X-FDA: 85527925434.04.6529E53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7036C180011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:58:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FQNvDZbX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903895;
	b=8aZ2tagapZXpPT0iiiHT9KSlbBUpwekkSfFhPScuKQ+zgeTXsMIoqJwFY5MYE+9VALy28T
	OssKjj3aDz9w1/M0ozM/t8XICs9qhYIPXdz+EwdIaJ42nPyuawIrJMMF21s+D/pTlkSuum
	wU4S3h939wcueBC/ViTL4I+KAjiNyIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903895;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MQBYLV4y2BBHSP5OULOoOvBxEvEZ/pFK5xZpicgbMkU=;
	b=lUULNUbDLwPiZRh2u0jAqMil4FVcBL9TF/t/vDxP+NLdiuxjl8FPfMAmyqMaHdRomnj9Q1
	XkWO70ILFhi8hMRwnfA0lp+AKOPQC2HbrePG04iXpmdaZYG3rmmX+1+1QIKzSK67ots73U
	ElugS6ai0yYGHAUEL2otey40+Gh7/5M=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FQNvDZbX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3E0144DDA;
	Thu, 10 Dec 2026 11:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834C71F00936;
	Thu, 10 Dec 2026 11:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903894;
	bh=MQBYLV4y2BBHSP5OULOoOvBxEvEZ/pFK5xZpicgbMkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FQNvDZbXHuyxUWWqGFq4IJUwu6z8FvuFQQt7wE3Tl0g9bxwYoyNSmgSfyfCw4yQJ5
	 fR2/eahX3qx7tCXyVCmAF1bbbRXisEjQzyc0u6tZglBJdJa0LSX6vhwmQQ9mUkDhLL
	 /VOXHvuj6eyp6VJoutj+mvgGeGNtoq27kvEeUd3Zc4nNTkkQ+NisMX6lOLiXUihJuj
	 eYGp6lK1k29JK53PjwyD5Sm/IFYKOjc0tblfLVGyEMxsaGzdtOtTBI8N+3HU4UHjLJ
	 7RW/Udh7x2/2hYyhlgeJnrKIMHW1jIY6Tuv0MwF6BxvzEaAWXyFBtlt7RNsWYWsBPa
	 ZuLhvwdcYUKCQ==
Message-ID: <07b84e1b-3895-4fad-b957-c2e35fc94c1e@kernel.org>
Date: Thu, 10 Dec 2026 12:58:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] selftests/mm: prevent VMA merge in
 softdirty_supported()
To: Andrei Vagin <avagin@google.com>, Shuah Khan <shuah@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261208234322.886919-1-avagin@google.com>
 <20261208234322.886919-2-avagin@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208234322.886919-2-avagin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 7036C180011
X-Stat-Signature: qpemrdrkodz3bcxbrr533dke3i6gqx9i
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796903895-762083
X-HE-Meta: U2FsdGVkX19CDai+FcQs6kevo1V3cHUNDPrbCHPRswQQ9ekBgIFy6E6Tf4JxkhVS63H9oLiZ4BX8hkrtikwMBbr1q3QpG4pv3zpbkEYLRxkwCgJ7YGopyPW67azE1UipdPKDk+/CTzmcC+xeiEV773GqID6jTt+gUkNOIMdbvxO8g9lOy+mXIuzezKN+MKrsiU0wpGQrDpyML46wnjKLhgC2bJMwg3ybVhGsWpLKvNuN53W8qY15Ez5SUCoLJ4yLAMI1ypygOztqMKUxvp8fm12fG8qun1b1WKCNInQ5di6W689NnbKRzeu8f25PiQUPM93JzjipAkCMoKSzhx2GOLWTa7YgpLbgKy34i//ABvMF4atQ4mmkbCX1ZTGczrl68hDTa8vxVkKF+mGwkc22OR80UD8UzH6T/7Jjqo7p0Fx6SgymtLRHO3EdgAVc2N4ue+NtVwo5/DuleTtp3cgHfc41/pzS41iDnOx1AOgozJMQCVxJuNgf2qUohRnVvgiylKXSFNTKjDtbKDIoUbDYr+6pJpsA1sj3H6vB8kK8cxNtLB6/V1k6Ka0pXpP56iRN87TR2C2HQIN7udXgOUu8XUNhM6WMqKZ2jrWsXFDu3L5r/Fdnb4r1lu6mbZ4UsM6h74XojwE2T0Xj78TBlwC2clEEXi62d160Di8zn0Q7DsSlDxkg7pvr6griB17Og1tPyBMr/gGoWvvJUJG/GaL8noSQP+5dPI/kP/dyBxiis2nP71HccM6TMingu6f81CvCSLJLcuMEsJfg4Rb3tQfZPtn1xtg8SzLYZKm2GnDdMYAJvNHYQe+LGX0iar2KJbo1hTi4sJCq2izUGpFuFcEN//aA9ldo3/4XWJWabZhSJQa3LQNDf69km48B7ZIZsi9JShFv58yNRHro0OI32luomXogB2xt7y97kJXTtvcb+spUVjo83/3tw7BN/qYh1eL8OL6F9MKqSReTgNySgms
 /IsouivK
 GR8bJ2GOZrCFkK4iB4SdmqwsXz1nFTL/1Mc34kCcZp7V5HCoHQkcNbmYBe/NFp2GC9W1V9cIe4ciIX9O9LyRwxbzSwFWG/8xJA6Dd/uBJYDosjpWzoTa5SBamUpupO6OFkUtMSYYFabjpKjAUbla6x0eW6E/xoVOgJAshcUHWGvPw4ZCxhZShjL7TJTToyQrzcxtkrjYjTi5mNCXKfl2I291C9cFQ+jsupc5WBFGOAFWXGGobuKlj8EL+OdEXNrKeYblckQaDXKCRe3TZzO/eB2r6bR2RLy0K2Ct7gCAYdK/9Utg6Ns6FvYOEzJQohKhwI0C02W4M67D4LQ2GqvtwdYnw204hLUM5hFwbQ7CdpqbtFuuCBzB3Cs3bpgUefzhmXPUtWnr3pupyhAuOY8GRZ9BlypAgAq/YQvZMl24oK/Gt2kdThwJubTJAQ/UmfJ9ustSZQcPBq8Men1tYRvRmqa6lqgERSjQHosASx6WBVei/2+q+8poizvih9dsgoViPPmzln3+EIYeeT0WrHBEBoEftTw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 00:43, Andrei Vagin wrote:
> softdirty_supported() maps a test page and looks up its VmFlags in
> /proc/self/smaps.
> 
> The test page can be merged with an adjacent compatible VMA.
> get_smap_entry() only matches VMAs that start at the given address, so

Can we fix that instead please?

-- 
Cheers,

David

