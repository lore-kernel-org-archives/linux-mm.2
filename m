Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8AB3606A6BE
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfqlakF5
Received: by kanga.kvack.org (Postfix)
	id 6BC7A6B05B1; Fri, 18 Dec 2026 14:30:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 694376B05B2; Fri, 18 Dec 2026 14:30:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CFD66B05B3; Fri, 18 Dec 2026 14:30:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2F0976B05B1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:30:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9F7B61C4367
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:30:13 +0000 (UTC)
X-FDA: 85558094706.17.D6ED670
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 197E720013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UfqlakF5;
	spf=pass (imf31.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622212;
	b=Z7539U9fDiNOjjTrDMuHUiXBwn2b2A4ZnvDc/OEJno5W2QMaUChfHgu5b+5dvzoeiPINOw
	TEw2Qn3FZkFenfl2PyUTC0y2LTbmw2NnPhSDBZ2juRSgIZBgltUNJCLrRekFV5wh3wB5np
	WEviloWxOq3Md2/+ZBIKEm+WpBirmsk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pk42vJmApqgFSLCz9W03vsko1R1/xFRDOiwh3yzfbOY=;
	b=WMtbgXZ5WaEWRW4sJa/jJ9hVVoWfqqljCzUONTmRufe8au5l1sMokkESV0cfg+sYTznWCg
	ywsNc0fp6jEkeppaBhts+xCpap9tJZeTPJzPg420NQ6RzDlfsniVix37w9f3yeJkCfTDdX
	SzVtxBuU8wFKR/7ttGoo4+u+tucnicw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UfqlakF5;
	spf=pass (imf31.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 499ED41A45;
	Fri, 18 Dec 2026 19:30:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F2D1F000DB;
	Fri, 18 Dec 2026 19:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622211;
	bh=Pk42vJmApqgFSLCz9W03vsko1R1/xFRDOiwh3yzfbOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UfqlakF58QuYVpsnODrXjsINEqTmTint07kYww9hOO2+IWqQmLWtJibgzyrjikpG+
	 pUmQl1oWlQx79fvtIUaVN+GCF1Y6s9UzXDkG7xvjDQimK4qGuwo8wQrwxpcTT2biNL
	 jbqpJfvL9q1o3g2UmbA69fMKPvXOY1wtJXR8Ar6qL/E5Ye6+9c7/ZWLO1W2GKxANIb
	 aPP3pNu70SCdRygcUSXuQrUVMznCKSFPZy+MIYyZ3El6OLoWkOS81pba0S0sJ9xQzn
	 UNvg8tb9ue56B+d+RxseDIfPAQRrbPsHwvUIKqmgAFvOiAQ/Ia3MNEd6jVz4TJ1h2s
	 PM/lPeKLoTY1g==
Date: Fri, 18 Dec 2026 11:30:10 -0800
From: Kees Cook <kees@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Message-ID: <1797489672.5794b424a0e756ce@kernel.org>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 197E720013
X-Stat-Signature: i8zfe8ed8s88rgy6y8qd7gtt5diubf88
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797622211-572868
X-HE-Meta: U2FsdGVkX18cax3FrggGkiMLtVxJr9/zPFD21Q2z7wGatxcQ7ykrz8Ns93hOe0vgGEsIMNTE+Rc1yHPUPOa6Vdxrnsi2pSL182RwayHdh+5DWxwUxUeC6bwQsPI5RAah1Ifzcsf9asCJHaE9Za5JXQ6jdBH/HukRYo9e7f4ZUq43c2ChIb5BK3rYn64JzKllol5NVEYXQ0M74kcZRRd7VdG73rUxJSHbdRrgh88b6Kd1qv+CQZVvBQ0JI08ZCn+Hd432s4SqvmURRAcZHAEw1TtW/dWyUbcBkxnaHjz3KK+Xl95tIuLQJMHsIo81bDtM9zLRMkG9/lrpjbDsw3xD6EKs4bjDtLZGSVzAeruJHPOrIuMqf9b5oPAYjQrrGzot1jk1abpgZvJwEuMbFo0YnI9NJ1zjPS8sfQ+5O7UMVDEmwLeKinSM1qDwgXCC2WQgWSzDyRG8VH3snO85VYgkWbiE/D/5dlPIcwqgg+0hIy91TpdD4t+H5Iq2byubGTQNRmG7gsjudOel/xtrHN/+EkPt4KkR05ttCt0rbFg7rVYZL6Gmi8y4MNLxgx5469LPqzPnvN9IqYk7snqmqyeQz/cFDb9ukeLwZ0N7BG38Sf1SlWKWPp9hBg/XGYqpYEWigvmg7YFSTQRjax9MUGrFiVJmU6F+WR1sAOKjonFUgMRzGbRFJuwktpfEdWVKfEGIPIMdygczBpOEPc8Kby507XgJIO+eBXcjvR5TNpijzMkzExSZMGqcXVM8IMx18vQlzCwatq5l1VYycWjUwYwXP4Rh9WUx1aupDaWEWzmfoa7kP6ClDlEjoitX+U+IhoNhtriUkx8O17DBLSniRbu2dorjv/AZYZgHlvGVyLWuZHUnYcIUB7EEigFUw5L1AAT0W3uMi5ZxgARxuYgaIF6kdoHoaXNfnVpWdC3Ww2ru9MWFvUm0IVsGmY8zZyGWL2QlbAYSxAwMeRSljnu/RM0
 m90UGzW+
 3v7R4FhilT1Z9xL+WfGvZZkQUOpdqgd3/TKmwy36RRbQrjuzwdOrHkn3yjhyNo8rnOa6VMOeKYlLGGTYbuLn5BqHJ3RzRmILVxLEwQ88YF/qXVaz7yHRJHO9xeO3qr4SfjArbsUfKH/Kxxe0tNzx4raGhIy5proG4WtM94m3dOnyCdyLuRIGFN8smUsOdcJbqBHrw1MBoWrATR7+5wYIKpaLhF4rwd9M0b5lhnGaxp3Ht4ZltHcanN5YmtV9VSydmXpjGaGIIMTAcAGjxFKR1FmkxxagMN+wB/HK4jPF57atkMx5zM8xekqn2wRcbEXMo4yavfGCGbqUaRVOhPGnKu6ffArEwIjUdSKP4ZuWIZD92JVxVXJol25k8gT0qlN+6Iw++KZVH7ufYPwhciVL9KKvuHrLnknzxOGIA9RDOfsT0EshdrXwiSHyybGd+JFqmW/+w2i8UyAyZbzNSO+FAY7RqNz8lHzJvgKAxTNyqH+Chh6ikQzA1+/M+PDZ6KEYrb5mxDV92InfezyPMUW3R+OAmUu/t5YZzCTVPv2mWJjwLSYeA8nKIaCwjyPsapd4sxW7T27RisbTS33U1waxM1NFs3zBqZzHxKt2m8goaTQFbNmw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 10:55:45AM +0000, Hang Zhengyang wrote:
> Failing the exec is the other choice, and the one Kees Cook suggested
> for such programs on the RFC that led to MDWE [1]. I chose to drop
> VM_EXEC because the marking can be an accident [...]

That works for me. It's what mm is going to do for brk(), too, and it
only creates problems (i.e. SEGV) for a program that actually runs code
from its stack. I like it! :)

> Patch 1 leaves the arch default alone, so a program without
> PT_GNU_STACK can still get an executable stack where that is the
> default. [...] I can do the same for the stack.

Yes, please. Then MDWE means the same thing for every program.

It tests well here, under x86_64 QEMU: the two new exec_stack tests fail
on v7.4-rc7 and pass with patch 1.

-Kees

-- 
Kees Cook

