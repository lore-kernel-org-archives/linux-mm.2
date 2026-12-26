Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3FC5606A31F
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 15:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EkSpuhKh
Received: by kanga.kvack.org (Postfix)
	id 574EE6B00EF; Sat, 26 Dec 2026 10:24:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FE316B05B0; Sat, 26 Dec 2026 10:24:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ECB76B05B2; Sat, 26 Dec 2026 10:24:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 12BD46B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:24:12 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E08E71C2712
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 15:24:09 +0000 (UTC)
X-FDA: 85586505018.02.13B2DB2
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf03.hostedemail.com (Postfix) with ESMTP id E663A20017
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 15:24:07 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EkSpuhKh;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798298648;
	b=q3mB7YfpSdprfWVBI2VYHTTlMRzj50cMQgKzZufSEQJS81COBB5Auo59igad8qx1O8fJ0d
	wo7RBcQR0CSsG+IiOalHfXZanjMdRVwaDAhWx+L5sg74b44JLKRcoOVwvOZ4QqGEx6Sv86
	JJCtLyXhR4m8tvWIO0tGtX+IZQKZAE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798298648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
	b=blXKFck8HB8De58LL6roH2MjxKejusk/iaks8iYH/KYlVlHI5tIP65PnXk/l5NSPQG1a0y
	yHRKsQYU5n82o+D6DbFoCZIPX7ibYakqnfT23M6egWXUodUfYCOPhLrzTa+Qk/TMPsZI+2
	sDpohSLZemtqOSCOP3GDeb0Mhpzuh/Y=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EkSpuhKh;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2588854f8f.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798298646; x=1798903446; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
        b=EkSpuhKhEk039vjSyyPS3h7xgxbG2dyNZNZnLtSvm5yQ+S2gQbRUOKMcd8CQ8qnbqF
         /facU5UH5HADXNy2xMTHGRKux5JMUtDlSuyq60dx5eh1hmiLc0UTSmekw1e3w2sOK2mz
         N2mpPIxh5DjQ9NCa68lq2yQQ6tM8AoclewzF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298646; x=1798903446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jaeS36fZ7jr6oRIrFMevaICq30rdSXS+/iJ3Z26GEbk=;
        b=1rnL1DqlyQXhcgsgpujAP9ZrQUkuXbF0S2yFlz22NQRejnwaBHQqvLsqPIScuZVb9s
         WOkkBOez4D4ypTc3X6HqaGn5JlNULPrWhA8PoOtWdK72uyK3GYFK+n8vgK06wkGf+7fZ
         Mj4dr9L5yyV3dSHbWeiRFoJSf/4NMEBU4sWfwR8egodbWwzVt3eEuu+ceP23eJrMWE3/
         Q+Sr46BwBIaByDQJo+OosJaFwuwL+KK+LLrsLscScXInl6WlN3yIpoXUIxe9zBgZPr+y
         y5IimmtcuSB/HRV89X5S9EtkV6e5UsTidnwJ5k5XLY/srv3sNuh4cK6QvSDoMmgpDKmV
         9yYQ==
X-Forwarded-Encrypted: i=1; AL+hErECkcBc4fcOH0VCMk8Fr22RjuikGKMh5wmsGD01JNqVLInE5GFpCYl8glSTkYh1sF3AuDYXtNJ02A==@kvack.org
X-Gm-Message-State: AB4q+uGxftTlY0u2y84is68ELLI6yBe97StimWU0It0hyNeD+jszmkkA
	u8OvAA6vvusC87oCLiElnqI7pM9nKd2RGJpTxAaPplvx7njRsa3GRq8AFTmrqfOBQpI=
X-Gm-Gg: AZFdTZfBrva/IchhTogaMV5efim1cR2dlka+Tn/6qRscsFGh32tCdxxLqSfmp5UDKpH
	uPvAVJdUjDjuuGjZsKy2AW//niEDaR3ko5b/D0DQcFvgkjG1jdl0JGCOWobPM9FDQEHGtXKFvhj
	yro4TwE2/Bb+VHl/vXB88M+TE3PlwkM+2xe2Ti5RhtlOd5YyiQB4Unbgwt3/KM0CAlVyeuUZFXC
	MNUAiJW+vBI81rys6SdBalisAgLXP0oRNZvt843z9ft72t+nBngu9uhhYT+UGY2hO3ZB3GOPQND
	esTt5wmE5ypgQtWKgZ3cAgcpXv2p5mqp6hj3tbLNZTethKSKy3GSg6tAOONXTozhw7pHuW5gODA
	eehNa7ily/mZnBHHeqrnPOkpbkPtXYTMPVErQnVonf5VBa3sGJG664G3iTuLqhFO5YyAZvPyxob
	tjx1hmHVr4YQ7hRmIjSaQ7Gb2SoF3sGUuxkZFJ9sNkfs3CqnIHaaLMz0enTHYTWJ5MW59Idfjc1
	UO4RcNle7POdE+JrpcuiHAFI/goLl+s0pSPcDupfX1Pmz71uX5mnijMPIdEXldA/A42hpplKFtf
	t7xrNaZPDTRSvwDrwvk5Hj+knhfE0XwLw5Le7+RCC2CIASDnDdlgmRJxcvcr/o9uO334CKVVmy3
	pg8C+udcoV22n6BvkVnFowYc0wgBg2hLI5CrN9eIJwtF4noTyfd9OXfx1GbdPygk5fl09M5DJCF
	jSzddrEpxnGSzYCF+/QN/gEEbv/VsXF5AaJZG+79SSiy3xpFDIbdnFFAO1zaWbh2ymXvgSVe/iV
	qYoAkwiSA==
X-Received: by 2002:a05:6000:2489:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4effe7bca8fmr24210463f8f.36.1798298645987;
        Sat, 26 Dec 2026 07:24:05 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm36768725f8f.31.2026.12.26.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:24:05 -0800 (PST)
Date: Sat, 26 Dec 2026 15:24:00 +0000
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <ay_cEM8Cbzp4j1ZA@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E663A20017
X-Stat-Signature: dejgkyrid8snmqh7ckrbqgdxeg1xsxaf
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798298647-122247
X-HE-Meta: U2FsdGVkX19XSCkTSsZ0lxofHXw21TnwyYgXuZY64hxstnhDFE4GGm/zHzGf5crYpEAw7PmrtvOkBVxFY4j9fzKO+opAhalubvdXLXYOXSQMcp73+TLU0wNkYH/R1mio9pA4kWXUTiTbR9RS83rg76XmReUW2+Fjj0HBay8URySVz7DeTH8pWb8MyLUDDoqOsKnfLkvxLP5qnPUU+I05bodN8Nxg1bP01JnE9dwMz+pxdn/muthSd/2Z+ZdnBF7BnCoiA2pY1lqb5JZY+qXcodmS+kOG4Thy/wB3fovZBtX8Ep8S3yxYDmMk5KfLbK98L6uLcIqIy7GpknX+1V46pr3b52t1HfffWEDV6QJKsR7uoNZYri93r3CUoeP0KhzN8bCWqen6vo9Zr9L/pXx7m6J8yQQI0Ok1FjSjouFRqUfjrV/yc5JWJ80x/ogxeyp0YkARXbA41iRNU2QiVg50c3K2r5rer31kSYiJ4LoTn8FY3+CyQVDN45OP5GNjjGatdgGuqvJj5lY4uiarIVRnvfVxEpyrf0XzM3gxVhBiYuBjYhP8KF6wuDx8TMVxonN57WB5zKIrh2uQ5X7d+H+YXoT67yImulFut9V6QMuf1NLDL6949zCxSr6Iv6QF7RHMIAP6AQuS9jdknCEEXdGHHd2u5zdf9qzuMOOsVxZjDDmzMdgl0ECug81yW4uM+pK/U7jQOEzQ1NbJSu2PGXEn5yvqRnp6Xttv+jQJf6dJhQTJnR0GpS1iJhPv91y95B7f+AmkPrqHd1x7eyCnbgnxwFmlAbwU6tKkPzW7EUCqU2TFnxHmb4KsssMuyRq93YSy7oJhDsFEEF6SM1/uqelgVpTe77U+wszDK4jO5UqQKnsiXmAe9eYliFkZ4im/Uab5z/TwfNQPFeRhfStCw877j5bALoUzT82ntAIUiLBSJ4Kxgiv4x+1A8/SvvCOFGWJTjyxsrvil9ELq2KRoFfv
 6qlOkon3
 oZry54TeBLvCodvtP6Qyv9JWIe7BYMCSPLCimjl+iraXwUfOZcm4dKQqQisc1q+T/bTGMesgQ+x28hrcLQPTPe9/pAgu59MDZ0/x/4+pt60BbnIQWiKXopK1VM+19RWcegOkKUY8hS8rIZLQzshrr7q3LhSqZV5tcMJuroPpwW8aj7vApvLm0ak4Y+Jx226HfpxFk9rQzzkvsWv3rAIu/jbcmKVlytYqhZxUruQk7Sh6rZZkp8/JZcQAouhNutiV+1YQd33HS4elhk2hQFU8ZnbjeLbub343TGtUd3+/pHlGuyfaYekFn2Ie5IQbPGec9JAXQ0Aa4eq6tFtt8uthYEtGQfYVlkf7S7KpvJ+rB3T5TWNjDcKrgtv8vXDA3Uyl15BfA9vKWw7LOrFK75PiT9vmH5CkN49SmM1kxOBtdWWJAHR5BIueALk4oweyv0IgNXTtD14Abye6aBx8fzT33CnGHi8isvYPVtamL2/PfUs5qQEIx9o4yaCHEPW36Z2Z7FJlv8PFTGlyqWRLtBFmK06sYv6E5XrAWu0XP1dDp1/Hby4y6bDns1YnH/1DB2WHwoR4kab8ic4XyhQzotPMZSu2lKOZAihUic+I3vN10LrB8Be74FK7mQjhq/bVgVeRS2kUUdqV0YNSxJ2qFEthTQO6uygY6bDwOdbd4CMPW7kC5REDYVCsixFMJnQ01Ltiz7/jGiCaUqeLJHwIYYRgoa6M/z3zEyXkNlqP04EsjCRwjqClh4FdMXFXSd85vOCvBWnFX5GeiF3cL/v7axjiCxuhL1S88Lw1By9/+K8kkNj5BmRlXiK1ORfU17efngyBmrREgrfLx7BuZgkbZN7isIV0pSAkEL+vlRn+k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

Thanks for copying me in.

David Hildenbrand (Arm) writes:
>NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.

Yes, agreed. With this a program can overwrite the .text of the process it
runs in even with proc_mem.force_override=never :-(

For context, FOLL_FORCE is evil because it ignores the protections that
userspace chose for its own memory. Or that is, things made read-only on
purpose, like .text and RELRO, can change underneath the process (think
Dirty COW and so on).

More recently, just this merge window d0c30c99c3a9 ("selinux: require
PROCESS__PTRACE for FOLL_FORCE introspection") closed a hole that was used
in a remote Android exploit chain. As such a few of us have been on a bit
of a bent to remove it as widely as possible.

Jiri, I'd provisionally suggest the following:

- Make bpf_copy_to_user() a plain copy_to_user() after a bpf_user_mm_ok()
  check. If we only drop FOLL_FORCE then it's still a remote access, which
  ignores pkeys.
- Reject PROT_EXEC in bpf_user_anon_mmap() for now. Programs will not be
  able to fill an r-x mapping any more, so otherwise people will just ask
  for rwx.

For replacing functions, I think we need to have the code ready before it's
mapped. For example, userspace could put it in a sealed memfd, and
something like the bpf_user_mmap(struct file *, ...) that Andrii mentioned
on v1 could map it rx. How the program should get hold of the file needs a
bit of thought, but.

>Chris has a patch to remove the latter pending. I don't quite care about MIPS.

Tetsuo has now sent the tomoyo one out for 7.5 [1]. MIPS could write to its
own page behind an _install_special_mapping(), like uprobes does for its
XOL area (and Andy kindly suggested that back in 2018 [2]). Then all that's
left outside mm is ptrace, uprobes and /proc/pid/mem, and presumably then
the FOLL_PTRACE rename can go ahead.

Longer term, I also liked your idea from that patch of separate flags for
the access_vm interface. That is, we could move the flag to mm/internal.h
and give the remaining users their own helpers so any new one has to come
through mm.

>Unfortunately Vlasta just flagged this patch to me. Next time when you mess with
>GUP stuff, CC the GUP maintainer directly please. I don't have time to scan
>linux-mm nowadays.

I think probably a good idea to add this for now for mm in MAINTAINERS:

    K:	\bFOLL_FORCE\b

Let me send that now.

Merry Christmas all!

Chris

[0]: https://lore.kernel.org/r/CAEf4BzaAbWxWfjn4u8vieaWzhjE+Af+KV8sLFH9kfgGT5PtAGw@mail.gmail.com
[1]: https://lore.kernel.org/r/52f17d5d-7422-4597-9653-497370255294@I-love.SAKURA.ne.jp
[2]: https://lore.kernel.org/r/CALCETrWaWTupSp6V=XXhvExtFdS6ewx_0A7hiGfStqpeuqZn8g@mail.gmail.com

