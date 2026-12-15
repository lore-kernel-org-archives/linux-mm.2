Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B045C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 04:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMpAPQo4
Received: by kanga.kvack.org (Postfix)
	id A60EA6B05B2; Mon, 14 Dec 2026 23:56:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E46B6B05B3; Mon, 14 Dec 2026 23:56:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8ACA56B05B4; Mon, 14 Dec 2026 23:56:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 005556B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:56:11 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8BE5D405F6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:46:54 +0000 (UTC)
X-FDA: 85544982348.06.4FE9E4D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id ED1C3140004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:46:52 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BMpAPQo4;
	spf=pass (imf26.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797310013;
	b=0E1lf+z9uIBKoH/komitnmGIfIgkVkHFKAzgWnRRNSjzl84WtyJvdT9gNnPLavWi5qsNa6
	cP85N3Z5KTaAx6Lls0VCTy74B4561gpSPL2ldYH6quREDmovyw/U5CeHEXiV0GXmGxicOU
	m6hCrYRZ/ChFvlvBHEBYUYdSpYLNQMA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797310013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=omOy7ix2v8p7mhRogFiVU30/sohsQaw1/BI63LX15lg=;
	b=UuIpgQy79ZnYU33Y0LeGCoL9cwCeOkqrMs+j9YCGlMquShIcMSSvOR6GLy81Jj9E65K7ST
	+N0ZnzijwwtVBtNTY9uSvcWCKRxmAdd4jxuGObaccCdm5Na6FbuK5AXAsOgGtyyPOKgYdk
	yKwP+VPYkj7R84Ghu4vUBokNAHLZGzM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BMpAPQo4;
	spf=pass (imf26.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C4FF6062A;
	Tue, 15 Dec 2026 04:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1722E1F00936;
	Tue, 15 Dec 2026 04:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310012;
	bh=omOy7ix2v8p7mhRogFiVU30/sohsQaw1/BI63LX15lg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BMpAPQo4BlQZJsbqvfQ75KPHVw5ZZ7D1eEMp/N7i5SSJJOzWkxWoeaDobKridVgFd
	 CVffUJ6IL1gfTu9T27fSn+BiHuCyTEKuq8pUgNKJpe/Qzd85H7qn4Txu9zw7db8QmQ
	 vywz515KrphmI/y4vOfnKj8TeRlacGcEJsj9OCAILQP4lDu9oTPxESCkvQI2QLp61X
	 qLKWp+Etv+4MT4zKh3d1g3q2+4LQPfVloEGhbUXr6qxd1k7px5SfG/hZGZCpVgP3Bd
	 Zr9VxkhV8ihWqsqF5ackhOHu475d0xran5URkGmrS5TawIlVrT4jYDwGoQHzk5vl23
	 aLU4DbisFdMnA==
Date: Mon, 14 Dec 2026 20:46:51 -0800
From: Kees Cook <kees@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, surenb@google.com, mhocko@suse.com,
	jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev,
	oleg@redhat.com, peterz@infradead.org, mingo@redhat.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org,
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net,
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <202612142045.45B97A1B0@keescook>
References: <20261209214808.21440-1-mason@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ED1C3140004
X-Rspam-User:
X-Stat-Signature: 7ni5fpbsto7i5bnregp7jew8g1nbpeua
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797310012-398327
X-HE-Meta: U2FsdGVkX1/ZmvWj2TW6dwUX4CnEj+uwkFy9a8xETmN6bZ4LVZ/GWflOvQNccO+Q4rtvyEYzc3RuajGo9E7aiFZOK+ZzVwkNDaRQoNH6SM74I6353baqFNNbhA/5DQzwWsTQJgnSORMj0U8rjF1waq08ZN4F8PpwHuj2mbjXEY0CnDrHTm8d5mp/haNju1OoBcH6+sZPLPbG+McOEwEtkW9cD7ZlbnNjEVyfw1JMgH5d/jdK9WhyYzo+YHQzlzFqmm8lDnELHLV9NQ3uY8yYQL6XFxaJQ3FwPUEyD7VHr8eZAlYotxZhKquEazGVjt/CZX7hcqaTSWWVWRdx+5YWQJ0ZP4Dk2Z8qHbwVlKqmLDH4IfKWhHzwDPFXRO9JEkZJGdE4dVi5DlAxnz4VyvJZVZg3rmkrmEstOs2eKQON5OQZOUvBgY3F85NQu1keB2WShgyM646LXx8Bslq9Tv4qhrG1jWwDShvV3knjdA1paACc4jsUR+jj2hkk4m/sdDZ+s9EtEUb0Cvah9dzvZzl2SyVWJ1YYLOSvrNS2JKqHFg2hc+IDYbT/CZmU3WugzhiQBDCN4wFkUUDTPZ5eVOK5x4FbctyyqLoSZpiI3FUloZP4Q9qDejchGSzgDkTz3UuwA+sZ5hz+RUubS0n3PFcoV6sAeKqRkE714XVDipjIxpoGNgpMw4SuDnhx3gOrXieoRACm+ctH6zUazU6/JwcoDLbXrDQKLMNgzDLxiWBMdfvHto1ax/bRbJMJ8rAQo+8EgS9RDv6IS47SGGxUESvCEphahbkL+IqMU60xhueBzkOLqm1kiulTmhufTwfTt2joXKYaKIdRPd2A1yqmlbSffanD4x0cd6UWFhAMwC3mo7tXZok2sjHOJ0juEuODkLuK4pY08gbgF1WU6YBUUK+u00Ee14rn1pxflGH86dEL5szkMunuRBjzGP4Jetb05DkPU4vG9Eu5PG89/m68Abd
 VHx83s4F
 BelcC6FHmRouBnVubl+O1VfOkZw34dimSYiYmK3cvt4yEV/A4vBc9ngPFREq2kNvcCzhCHGROMYWMe2ejeCST/FGx1ViGlBqPYNfJUFkabSzN3QSAvwsuCoUbUmCAeo8B/VVwam2hcJhEtyUyiI3e1hc9lKhPMKGIYnDsNuPPZQfrv5jGjyqp1ebHEwI1x8lQ6KhFCwAF8Kc+0YE3uyIr+lxwqRyE5Y8YKrIcLJ3cfQUCbUM6jrmmreECJ80sQwCiffZV88LvonLnVMiG7724oTz5+Mvztg6oJWZmqPLfG8S90eAbV2LzBtDI6Wr21LjfGbbN2KQONgj6KYnxGB5XZg5hdu5yGcVx/9vPPd2m/RZDv1fF/IqAlRMxWyOkR5jSi52hDi987Xmzo8q49E9GFiy4NSxL6X60ZINLpSb4C3ZOcnTQRnYRaQhXSAb5+tFyhXRP3tpW6jAqEGlnHSx/uFnz0skQ0GLrd+1BxED5FNXPwNnkazKHt9OtypUgmF8qrxaxXMQhPytF/rVDGnAnnTNBJVizmSv6yNhk/uo7W5ixUKw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.

If we gain another such 64-bit user, perhaps we need refcount_long_t?

-- 
Kees Cook

