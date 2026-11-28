Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEC93606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VgrsBP1S
Received: by kanga.kvack.org (Postfix)
	id 919AE6B05C0; Sat, 28 Nov 2026 13:28:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F3B26B05C2; Sat, 28 Nov 2026 13:28:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7DD5E6B05C0; Sat, 28 Nov 2026 13:28:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4CA476B05C0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:28:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C183D1A0438
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:54 +0000 (UTC)
X-FDA: 85485361668.30.F1661D8
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	by imf01.hostedemail.com (Postfix) with ESMTP id E94A840008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:52 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=VgrsBP1S;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890473;
	b=WQKuBv/AJkHA+4UhWTGqEj8cr/olW4dFdBGvv8cPi2a2NbifeKKeh1csCZLApDoljQl5TL
	7qWSwdzGtcXoZufHoMn8+owhK5dtbSu4BzuC+oMmWS94G0XDGP+KfbMhG0IJFtAiNF1iRU
	leUbU02hbcxxk8DTMngATtlbp9zB+ag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
	b=f5BIx2kDmNa/aB6PdaFGm+HmE2Q7ANznlAzVdomIr+7egbPZNS062aBlSiVau8XCjtUO+g
	iqNUSyP1lcCqTN+e4lgP4+nzzjhzgzqGsk7YK+x5L+0GXz497tqtNR4Zppu6KajB3TdUJs
	uVuiyn++BW6MMa/BqZvkQkD7PfcAiKs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=VgrsBP1S;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso10554958d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890472; x=1796495272; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
        b=VgrsBP1SJmWfH798h6lwRibpDQyfjCxbw2y4ATqxgq0h970Wx71GF3fZ7Xma6ccDB3
         eRsvqMDga8ybXsXfducIDsIe8jeZUoYH2bD+FS0On6XbfS+MF+yQUySyOULh+vzrgU4a
         o01zANoelEkXhgYB+HHEHn4UKYsrNVJBYYrw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890472; x=1796495272;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pbqkVKTwkANdfpPS7SBzcnIpwG/tGr47yiVJ82mmtAc=;
        b=lj0MAb3wEz3x6YV9jOmEx60SCrpjbPdkCXqwm4p16x0KsoqFeEg+loxvyQD7TV6o7E
         iMzrLgValYo+hazcvKQ/rDt0dozcZHJUD01mGvRVJX3F0aM1eAotRs19rgBNZXOSFYx+
         B+ObDsOdl+/zvIdcVOcEHv7CxgGNhw0TMJehRraED3rRVq586cln3sqEtDKr+Wq7cOox
         cgA8J/46Qx3CaNjHMKuuIn5kw4u3zT81IyOUy/qy+8H6kB/T65iYHlHa0Wrsp4qOXXV4
         WXZZnS9pzvP2l1fubexA1y+BQnyppa0RCn8o1nMqmpJCGyDvr4OV3is0VaXC+B2iVpXs
         snmA==
X-Forwarded-Encrypted: i=1; AL+hErGpGiT1eplDoh9wyPD1qROGa0gNxF/SCsVeWREUH5PNppqjCe1SRT9J60lbnNszminX0nEXOs7uQQ==@kvack.org
X-Gm-Message-State: APuU4Z+BlJbglCoM/49yeOrrH2JiSPoQbaomw2ewTCMn0KxhsmnMLZYr
	76bsoevLtQ+YMMFXG5CaqRBfYLfm4l4iUsg8/3kqHM/ovHCD2snWDLRH0pJBJjvrbxw=
X-Gm-Gg: AZFdTZcoVVxLTOPIx9/rmYG5ZQ52hIVuczoLNA2nHS0q5cXaFl5bRA8+qQJkk727zjU
	bnqYTOsOaOp9AmHosMEu3WlVnr7rnUKmF+NPdzLbV28+j44vT6j8E6SztJTggSzFuO11vvBjcbn
	vL/CIeOqt2SYdUGyBCeKo1Xqz/sOy38Upl3ZGGYXnx8Kf4Q6pUbtmK+Pnt1HqBQjzey80p0Ec8J
	+ic/AYf+4Icc61wgw4ru9VQ5SM7TR8oUcG8JOETFnAkr1Lc6Pc32LuTXiqZ4+62YeU2SUlYGRwc
	Cy9RB38XH1jSC4mbuBxx3ZKcNtHBjbeMUFU6M0xlqUwBZQksVZ5dIaI0bQOpNUUmG1UlINVa0fu
	ZCrdj+em9vNEHgyWNJDNYqsF9bj0K/vk9Fu+WWPNsJv5rAo1xWmpr8DQOa9SpDUFChOne6QU8ah
	Oa6Ym0h8yIcXRK57e28oDc9mlMf8/L1kWL92bqPk4Kq2tPtstLkmIitAcx1orddsWi4b9jkBVBi
	JX7iULJkvAFSG3BQ2rDrXH54CWEXAAu2h78oRLowhUUJCk3QsxvID37pvn8cOCAar6XhgP0QHoO
	dNHUJu8AZji3v0DhAQ7SG7S2MZLt9+SzOwHpD4/PDt2zW5T3o2twOd/EY84isLplFLaItIzO/HA
	fy5lXxhw4SRrXqMxMSQ5NwKr9mm3rhN/jVJ9lTSuIBr++vUpmRaOriAriWwUjwT3ayHZDXtMdyS
	7ILZ3yUDWeww/74u5Fcbv1mcxwYmCPFby1SD8eAtmuqUePXD6x04L10TTHSL5M4TTLRyJAdFg/p
	kvT7FmVM66uWFrnwLNd5TA=
X-Received: by 2002:a05:690e:12c9:b0:67c:41a:bf5b with SMTP id 956f58d0204a3-67df42b592fmr12948184d50.9.1795890472059;
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519613d50.3.2026.11.28.10.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:49 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <avoD9gIBLvMW4vPp@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<avoD9gIBLvMW4vPp@kernel.org>
Message-ID: <awsdJYYDgmMa0uH9@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Stat-Signature: z1enrhb6mnn9qx6aunr6qio5opgz5cof
X-Rspamd-Queue-Id: E94A840008
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795890472-778878
X-HE-Meta: U2FsdGVkX18kLP29PrEApwrtqnKsJrTltNkZeReOf3321tjav5v6hihRNXVffrbxfbtYgdCKYOSRg+w6zz1PR3Q7wnramWJrQZGWdUyrSPVwNhgafFhSMx5D+3L0NHeyU6eYFnMSOL1ivtBWD/jzxC64S7g8Yk//VDQqaKgBUbXw5U0LEQBvq7AtKPV7oumxQ44+Dz2Dp11MiQr0GsvS+pF9PltODVbWjuEVX0BQ3mcl0rCDyKogcYuDfnO9F3IfOr94rCMJ3J0mxuurJ2w9TELjjmVOBYNIETikw4Mq+5px+lNwGTCYqzP/Fj7ipKi3cSAhq/65RTh/y+9tMfnJi4XuU6r48RKiT6Q64v7Ax/qYucBuUKSUJfWbOx5Rjll2r3II8ypLnhZlVpLCdtksIAOh0EoCJsjkIBnfkc9WepX+N4ZIaLElaoi362DNOtTVIiyKDFZzBpv/EeC5Tl5H+APM5KfTgqRxgSRld0QwY4qYrGLjX7tOQKjGEpRlLSrZKkcmmbktAcAQ4/x5nUQ+5ePPUZk3KonbdVHLMoTdN+VDd1EM9Ua6V8/QPEShyePlMicu4rN0zdqPWhy6QMVEhXrxcl72Az5hHGBGJVkqwz/TPABVooBduK5xWETPDGtSiqWAIhTlLFk9EEDKYZvxrYXzlWmLyclfL4q3WNNT5GK2fCDTnZCW8RzPidderKLoGjkgYM6Dd33JBa5PPgxVm7vziUnlwk9PO1gML1J3MZHVrdmAmwbgMggkxjb56aBrEKSfh84QfrnywYF+qy2rejJoeKDtGOXmUv/67h3dO306RvwpPQV4Ay3gJTPnZiLBO8Bi3eZbvb63uwamJlaN2Nq1gySM9K55m19LR5vrb/JgBDAmUb3XBhAx5FYDsoTYuCNun+kxtR30gFROV9mlwd8DRTZRuJ6O1yYiTm6X8Pcf+O3m+5f7USiAzc0E+fT5GekethXkiX3sr+OuzO6
 CSWND4bG
 DrJqlBByRaI5Zhw5e27yOHpJr3rdHTlnXhIde6VmwubEBLksnnQdsX3x4zkMbpuqGVH5KCuKkcqS1UW1XoKr5cXbLtl/oOehu5vtVvKwbt+ukp/ZBh7qN6hcoFtQjRUSz7VNe0rNdjgBAdvHco3O8qM2TtvqbiF+maZ0AiWPNSbcRNnBglLNUDiL4ojJwuuY2cmLyCfW0jCpcVVVeW3Aznhe7WYzSlcRkOnS3dBiBWlyGVbEmJjgCC1YRCaCDXVW+peE1kTuz0TxeDhLOjI9hv/TQpVmvN3l1FIOh/LpNKaDxKfGkCyLAsYNXA5eiJyRYgGmtwGr1aysDqzmuvVYSEmTnIr0UKsK5E5EOXMjxygQFkZ8EaSjQ5Jqd3AF7EYN9VWyJYOfx753HyDrJ62Jj5Qh53yjDDxpF/ti7kY2fnq8tEUAwmKBlr+vvbp0MDXITxBGhXnwp7iUwaXyC/wqp2ksSmkXFyFrwPuBBsscidTznD1oOPjhH5zq8S//sHXIf+TwRPqdbB+LAUfCGdTE1BkxNDWZ67xsRT2/FjuF7lur0U+ReMkRLB3Dgp3UpA0rFPmPD3zLOdyr6TnODcwjKlREN43E0pNj4+frxAgDpi0+6OwwJ8WbVYk1A8m19msV9XqDEKa0lc49oLK6a4r7hei6s0jbsSeskOOEj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Mike Rapoport writes:
>> I can send patches for those separately if you agree that bootmem should be
>> counted in both.
>
>Yes, please :)

Will do.

>We'll need sysfs at some point to lift the requirement for debugfs mount.
>And I think it can live in /sys/kernel/kho and there we can have incoming
>and outgoing and the implementation can be in kernel/liveupdate/kho-sysfs.[ch]

That sounds good to me, and that way kexec_core.c doesn't need to know
about KHO's files at all. In v2 I'll move state, preserved_size and
restored_size from 6/9 and 7/9 to /sys/kernel/kho/incoming/.

Nothing in this series reports on the outgoing side, so I'll only add
incoming/ for now. The bootmem size stays out of sysfs, as Pasha asked.

>BTW, kexec_handover_debugfs.c was initially given the "full" name because
>it lived along kexec_* in kernel. These days I believe we can make it
>kho-debugfs.c

Pratyush's housekeeping series [1] renames it to kho_debugfs.c, so I'll
call the new file kho_sysfs.c to match.

>I promise to look at the rest of the series Really Soon :)

Thanks!

Chris

[1] https://lore.kernel.org/r/20261127122536.3708770-3-pratyush@kernel.org

