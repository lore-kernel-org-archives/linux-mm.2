Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AD3C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6a00FRS
Received: by kanga.kvack.org (Postfix)
	id 8F55A6B05B0; Wed,  9 Dec 2026 12:13:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5F86B05B1; Wed,  9 Dec 2026 12:13:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BC896B05B2; Wed,  9 Dec 2026 12:13:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5934B6B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:13:20 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7476B1A048E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:13:19 +0000 (UTC)
X-FDA: 85525090518.30.53F2555
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id DEB63A000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:13:17 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E6a00FRS;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836398;
	b=1A/2M7m1YVbWGL9HhhwxhSao4m88aBDqRnj2RZikj7W4m/tYXEvPUqpp0esTkejW2srvSf
	33ds8YgOWFHb0w3oZLhgIMxZkwYMfbc9ajo6NV19cZ6mSYz0b13ulf7biGUUbPX9alulco
	SUvHVDKVADBZfV4+bO+u1QDoYb1sTSE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3W17Zs7KC7d3bHv3STTDjStfSTL7T4L5DYdn1E/NJn8=;
	b=VG2JUwfHGqc3oC7OPzK16bq2BujJ3T8vLtYz7rPmCVOx+3OKWuJE1L4Cm5CtCLuz6vq/Pt
	ZQKClO08wDLLVbS9zgDrRDgofiDUkt9jjMmtQ7sD3SbmJx97yFWzM/HiT1NtBx/K4mGH+Q
	N9lhmNTJ/zay+gsctU3FB4065ARgS44=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E6a00FRS;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6C02160A03;
	Wed,  9 Dec 2026 17:13:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1A91F0092B;
	Wed,  9 Dec 2026 17:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836397;
	bh=3W17Zs7KC7d3bHv3STTDjStfSTL7T4L5DYdn1E/NJn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E6a00FRSyygNOz2uVf5l0eWoBqVFrjOYB4NmMe3rpI+xn1fjC7y/nY+s20FECD2TH
	 nYMIWshfSc5xTokTdsZOyFStwLQ+JeLO948Tg+JUNwdR4VB9hG1OQPLHK23+TFFoCQ
	 vV1nKOhBbnjgWFrp6OAF6pDSss3qvXg766NjWha3ZtGhC+rKO3ZTDGaaruamvxjNEf
	 aC6nYJEf0G/O9PiokP60fHIRRv9JlZA7mKr4UYrOvgMck3dRMB8dcYT0PpDi2jwxN3
	 Ht2mvR7Cno116UfKMjVrjatkvgp6ItFTfzu1SbGrpA7CWCpl2trKx8Hokfc3FwjFRd
	 WxydXDoPOQpDQ==
Date: Wed, 9 Dec 2026 18:13:12 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
Message-ID: <20261209-lustgarten-pechvogel-festrede-d7e7bebd66ba@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
 <sashiko-outbox-259038@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259038@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DEB63A000A
X-Rspam-User:
X-Stat-Signature: ywk8t1q6brgckpphbayi8qrabjne9mwx
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836397-14400
X-HE-Meta: U2FsdGVkX1/arKH+4n+68izRh7A3w6aVjGk1iwujNxroqj+HryaAJ1E+tUlfF9iu0dyv+EwtNwyGEHyO/+Bf/fIso5Sj+e2nBlVvn8TDRZm3rYzGN9IJyr7xylYpZVBknVIi1WDsecaCVlykEx2j2JoxuPJ3LX+x/BHaQnWYaLH4HBFanpGFe7O7PQMHWk1YvgwGPjEh0kWXA51EtWh5emVo+mIw5u0TaEgMAstoz77wO85ukfwjyGH+fPFyTNWUaXAXkX3A/wTCK4XnIBQORpI9ysu06uYU1q/rn5wmUHPv+lmmWXZQ3wsZI//32OIzAUaZwUFwQzm/qcmPJgAh6W6h3AxPjKOl7ddTaXd4FAoZQxi4ghnNgS855Ypv/FKcLp/EQuwaBkYwFy0l4qb/f+ZoES2xmah3+n+ou7p5W8bxQ5VZN8mSpoZGK6Q5P4id4kXNQ19ulqdJrCTYIaP3s/8JmoXTqHKCPU3Gyvci/ho22ZOCYLwa1pM2Ue7KFP3MlpJ3b+pswrwhULoIidOfNNRyxu8uXZ0+IBGnFHe2Zqp8akdYGscABjTrY0/DWWrWO/FQ4SFCe7bfmCObluFg2WQSmbBFL9PtSyyNgKPt7WKaenIS6k4PE25gxQHAtKRWdVJvuLH5oCbjy41qej2uhccEW+MYUv3jUswig3DEbG6p5fQrVlyQnigk+pyDFJooOKUV2wV5yBxqUlw0BOnf6snErUmxxX35Tz1A05aD98SGtHHNA0RlHCs4wqxDEfC5JqcPIZ+tsZUIXhm2UrPwiyqQrX2R1izqnm4UGc60pFE1PZi4p8kPHlEOSdS4qsnBNuCvWhOAeURX7cK3COrKRU8s1dnJ8AnjR6bGrqdrQmrLF/03LHux4OIBjYifwAvXI4ct6SsyMwLN6CB3oGiMZakcaD/S+Wy1hnvcMO5NE0COarrZMVA9guZfbXWnImASeuBVEnMDvbNl9IHxtwJ
 Ixv7yNBv
 ocW5yFcJd5ODNxTUsUcPgertYVcc9URz0gBs5F2KbMsVHrFCIf6C1Li6FXhooCQuCqh7OiAFQ9KTZp0rJOfB8KqW2FbX7Dd8PDbje92OlbUnawE+DWAheokbQlvd13aOQa1BRRNuuDleTRwtvSPUwmNQV0gWPkxMSiLUU0y96rxk//ud2QTUzNH+8ea4j/pOjqwE4PrvD4ZtA8OKiSsuIaINgF4UgLizOQn8gBlZMrt4zZTSHI7Qp339VmgVDi4UhMVCg5GJDsHqZumqaGapSfL31zurL3LxzIwkf8LrdGLfW3POCaFjg4tOzSzQCJOmB9U3graPRJnbR6VMAp6Ous8pn6H2LpjBeXKZHsSenH7LaDLXxEti3ExLokuI4roQD2lyu29lQcfnAGmhxml0mncNcYKb8AJBf7d5c4joyppK+QvC86hKJxvQHdsETzbtyd6/Ia1EqE3QTmnR8aYcetsTB/EGcT8n3+KO+z4V/2QB/zIgKGmTIwK/p+JNzFrbL+/Rt3jw/puHKDWIK137le1vL0NSwAgwyGkueHBNra1cbGUCMpTeWUiUmAtsc5PJcQgGOOSxUZlk2IdJROySGK/rmILYGkd+bAVW8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:24:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can closing inherited files before flush_unauthorized_tty() let a concurrent
> close bypass SELinux controlling-tty revocation?

This is mainline equivalent. A task that closes its fds to the terminal
before the exec or opens /dev/tty last keeps the terminal on mainline
today. No race needed.

