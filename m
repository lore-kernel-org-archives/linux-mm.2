Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C722E606A33E
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQWhuKny
Received: by kanga.kvack.org (Postfix)
	id D957E6B05B2; Thu,  3 Dec 2026 11:15:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D46656B05B4; Thu,  3 Dec 2026 11:15:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C34B86B05B5; Thu,  3 Dec 2026 11:15:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D3EF6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:15:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 60B991A0783
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:15:26 +0000 (UTC)
X-FDA: 85503171852.30.B196653
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4AD4740015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:15:24 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aQWhuKny;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ardb@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ardb@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796314524;
	b=H/PRCoeN+AIl3suFzwj2FDApJ4y9KuWwG4mHyua0fuV+QJKaHAtxbRaSWNhkUT0rDxZwT+
	hCg6aUwM4eMT9UT+o88tdAlS7BcACx/41j8sDqqH4x8vea76T3i91pHMTthRHdPNoZJ6xF
	fzDZJNK8/JVQLHKStRNQ8O7tcw7+XeU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796314524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5slSw25mhvdeZWEPk06jMDaYXPPeRTIzF3FHrBFznU4=;
	b=s2pB9ZkwtqbsDswckOuKEicGgikt8oVfNjbV83beEwui6hGy1eaIeCTCvbB7OA400VOD/R
	G5QIyz5Y8vguJoaF6fvLXXq/72WK0vcfwJOkuAAdNyc3m5//Z+7JQjUqYzNT3+oc0omXGc
	L6MMDJYX6R3IWH+gswzTyhz7ZQ9LnTc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aQWhuKny;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of ardb@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ardb@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8094341E5E;
	Thu,  3 Dec 2026 16:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2E1A1F00893;
	Thu,  3 Dec 2026 16:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314523;
	bh=5slSw25mhvdeZWEPk06jMDaYXPPeRTIzF3FHrBFznU4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=aQWhuKnyiq6Uiqbynz2eyhfI+OatBQTNLKIo7AfjvFWms+49l1FCkf328k++CP7QQ
	 tDcSX7qdI7penvZ2gRbiF0+RBsHxQ7thtu3ota4nIAUCe9JnInFs8NOxp+f2p+kvd8
	 N9irncoReiUWfAuzgn4W0elau7Y7pTUZ+ySPV9UlyIBNSd9w2oGzvUGYJAUuDYPYae
	 GcFzZSsVcrDAlrYvxCMQ81siQ4g/6AB3PXe27ffUX/lboSq/T7hiz7HgBqazrASLtj
	 B8UHWXQ6xXrkj42yDGM4BdNa+fMnkXBIpECfLFA2YdCFo324sUo4GeAyAjFJhYtEZE
	 1KG5Iw63tbbtg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 355EF198003A;
	Thu,  3 Dec 2026 11:15:20 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 11:15:20 -0500
X-ME-Sender: <xms:lJURaxGPD-62RBiwUuvehRoksHt5HrMSDbLtQuXkBAvSpqxUCe2y_g>
    <xme:lJURaxIEZNSR2SAUQoAThVjpV2KOIRsHcrOWNz2OcXgFMG7ooNnix0Tp1j0UTzbJI
    2XRdlXRlxbHT6y2QbpQzRyf05tIYENPi6IwHIRsMWbuyOdxGZWPhhyx>
X-ME-Proxy-Cause: dmFkZTFG6foWzo6yftxjdr265sX7MnV7kNxbgfEcq57JkbfF7sXvNHT21Y5jInMb92KhQh
    qZuEmoeMHUHqNw/RtNT5GQfpJccjiYcBNxmzhgbAxxSLJQuJUvpLYg9O3Z6Os/dPz89OCF
    poSywk8NMDk4pVSt7Nt5XALGZMuuvr74lzaw/uL2wcXYLg174gOG26E5W/BRNtjNmzRuu0
    //vQPM2HIM8mwETDY4pcFO65KZQ/H3cJCIYmbEdkZTFXN8SKebX2WAAByboFixIxlPcyjd
    gh4KXwhGXX+ZGNLz8pDMT9nXiIw4cItDj8SH7zg14L2kAXxB7fldvWpSB3XrAZF2JZmXCg
    JKB/cQCs0zr9n3Zgj6JiqfVCWll7H4dsxsWmjwhZItauel9DeslDmxHRktcmQsgWkbsdPM
    QbCpT1lpGGl05fCNJ7Wm2iUFqplnQCsNZz8RUf55pC4rWch1tT2qgOQUsPRhDRzLokkqCk
    //kY4vABGiMzh1rIdG5Bel1/zozlNeO+JfwzFCEHzvuyEy6UMIO/Qnha6atd4dpNcGVbMs
    xj1/eswQ+pwz0nr8wc8b7exqQKnikin/tmsTG/3N8UmfFGKvIWnXG40kBEqGGbwyEJqwsq
    UH5D80tWAoWSEoTMRTsV7HLLBguVk1g4+H08Gp9Td+Gqx3E15VbWcnRltbig
X-ME-Proxy: <xmx:mJURa_XmhAviwRolSVl5CwTlOu5ycVrYXn1XP_QhTlHkJxtv1nptPw>
    <xmx:mJURawpqYQgnowDciiXvEXUuCPVS9lazOvC0w1KJ9iH917PNCzNOww>
    <xmx:mJURa0d_Y4gi2KADr3BqyeNAjSgtzVxWXvjwWx9CYRZSJyKqozRyMQ>
    <xmx:mJURa2F6DX9IwgJpvYJEev1t0n88RqMrchj2TANg15x7OsDwl_bSHw>
    <xmx:mJURay1I9Ho5RHzP0nVlds4-oTyMUSHd0j3v4qIOsJGumA7uFo_NLnDl>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 31435F80096; Thu,  3 Dec 2026 11:15:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Aiv10jouAmtc
Date: Thu, 03 Dec 2026 17:14:55 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Dave Hansen" <dave.hansen@intel.com>,
 "Pankaj Gupta" <pankaj.gupta@amd.com>, "Thomas Gleixner" <tglx@kernel.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>,
 "Marco Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 "Tom Lendacky" <thomas.lendacky@amd.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, "Mike Rapoport" <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 "Karl Mehltretter" <kmehltretter@gmail.com>
Message-Id: <fbce8196-0017-41f6-bd3b-c21a7bd19339@app.fastmail.com>
In-Reply-To: <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
 <6d2eb0f7-a071-424f-84ea-f6a0429270b3@intel.com>
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 4AD4740015
X-Rspam-User:
X-Stat-Signature: omrcfwthx3hngefykugp5xrw46q38hgx
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796314524-902283
X-HE-Meta: U2FsdGVkX19ZlOTUS4/qVLqWa0W6GZ1CrcDAWKhCJQWcCWlmWOfUU8wlH5Ob6EhLnDoX4tkPHE5qLeFm7McVtjBTXk1P/0KvirckxNCJfvwun2cmtpWadvOhxJC3wDwx39+Bf+W5SM66zesD7Q4kOuGD/ZDqocvFGk/ymIEiHbQjNPtWhkC/+YaKBKi1xyiss58C9uF8gcbADgxAkpZH3nYU9xTP7/kLMF4pIRY6Y3hHSk4qLpy1NcErYEGaqICaVxQD/03XVujSaln8TmwatAEiRIltGSDr4ICcD67tUdEA5gFAJjBWK2i6ZAfv6ZmSREF3Pv4bnS62Jtrs48KB2j2+QPVSBPOqbp3ce6oX2VXiy9HV4Rak2vR6si7hfZuRRnvIj6+a9NHYu4xdNoJZVvazJBpYw38Hy2W0IE0QVhYiV/xVoIEN070g5qz/LoKUyXnSC4meSsmzppFzGvHGVT8WaNfcZ2vfD3+OwTTMnLCtLSWYO+vQGzRV5pOyJ+2QSmETQKh8Km5dCf8btABxdBc/eNA3C5BZICmcl/8prY5euLzbX3eteBF4FMBa6lETVvlX2M19j7PrvetjKfjY5Jnbafaknr7KjJwnASSykgKJTlfyRO79aOi93bCxOgilY9XBjnpWJgdu41PqTnK+dxzrWQySogzrySzFN8uz84j8p57k+YoVSpV9IYv6XB30mRsHy8SzJadQFfy7daMehZofH1nusglGfzhzws+0/OXJX+gk09dMaq3EluHHv2c3HMeZMjqudNQIimHHT5fT4WfOvT6XC7lLzh4jF6ZPShUUEBmILJvSd72yQgKG/7LAW8TCDmnSj0BtYYA7R2wjaj7+tYsfE9CMJafFlNh6/tcWIcHZ8D3UJd5g8uSnkAi20U3dcmyO7g3xb+vlIOwYtGj2QO+cQNX4ATrCKl/L2o+1FcpfIw1f4YgxxBHJM5CqdP+/Og4uU24dlDoNAeY
 4siL8nnh
 xyiYUEyAGVSyITKRt8j8ARb8lHum2OOTnAUdDE8H/kYbf6C5t9iLOR0xFMNeu9dBx47FNPq0oVxVCCR+dqp1aNRcxEWy5Z6+zb/7d6wy/M1FQOUUUDJt3S4xendW8/pvfUTj1210AHg/LLALRbwfp4xyiCXRFqEVAiHCrcdZPg/NvTFs6WJYlz/fPB1T6hmL2V7t4DY+gnxjKEPyGc7r0G/Az6KFeVjKrCIcji75vGCyXB3k0USUTK4iF+EaEORmEMrn+k6aBd66M7+LkMM9HZIAIxptUW3FkogK7hF+rTc+3FY4lS9E89Nbnba47ER80QboNexsCUR0IW+Zn/OBT1HYwPCRg7gHtdl6M9WE0H86MagWJEpbV14lCjCJFeCOOfWRSA29k0JwjShpJhBbGq1Z28NVROLOnNe0t2UgTg8Wxip25YASSuyUhxlgVxkdgEEZdtYAtNyWSurT1ezPSjNNkcslRKkMTW6u6oTGKv+LPz1VatJB47HKQrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Thu, 3 Dec 2026, at 16:20, Dave Hansen wrote:
> On 12/3/26 03:35, Pankaj Gupta wrote:
>> +			This option is best effort and may break the mutual
>> +			consistency of the various memory descriptions provided
>> +			by the platform firmware.
>
> I'm not sure folks are going to know what "mutual consistency" means.
> *I'm* not sure what it means.
>

I could explain what I meant by this but I suppose that is not your point.

> Why don't we just say it can and will break things and stop there? If
> folks want to know more details, they have git blame and the changelog.

I'd prefer to refer at least in some way to the fact that it may not be
possible to reconcile these with descriptions coming from the boot
environment. But I suppose even mem= and memmap= themselves could be
contradictory.

I'm fine with reducing this statement to "this may break stuff when
used incorrectly"




