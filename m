Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BF9C606A693
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Xk7DpDYb
Received: by kanga.kvack.org (Postfix)
	id D26826B00EF; Sat, 12 Dec 2026 04:32:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFDF16B05B1; Sat, 12 Dec 2026 04:32:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C12776B05B6; Sat, 12 Dec 2026 04:32:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 987306B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:32:43 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE9211A0B7A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:32:42 +0000 (UTC)
X-FDA: 85534816164.01.E52D19F
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id E6A8A180006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Xk7DpDYb;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.219.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797067961;
	b=tvGPqs+xQPJL0eY42U9fX2kLDb9B+93maylFM4tYYxCGatqtzHc5CLITURr2CVeTdibk7G
	kqIEv4BSoaoHvO6QIbyV+G4k2CYQR8mOLR83E3LbpMTN7yHYTp6eAYHKCafLavjIK4v12A
	5s/Rf6xo/wTKv4x2kl5lv76P0h7Y4aA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797067961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
	b=G1BmqeOGe5sG0sfeyQslK84A0aL6emARDP6BsIXZzP7CLp0QWVqjRESFDbSc8jUFOxWS3M
	j9u/2qHz+AwhJ+YqG0X6oD4e6Tm9mJpwtFvb3qYaNBDMx3ISyePWEnCBto5BR8RNS04dJC
	YI6PTqBJwxhfMSMv2D94FCSLwWj8ONA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Xk7DpDYb;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.219.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923e570583cso13057366d6.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797067960; x=1797672760; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=Xk7DpDYbIM+BN+lAP/cvAwAz4s262BvhrfMEZJs1F0UTGVECs0J4moEJlBUOSN87LV
         QJZy9O+ouCY2n8VVuGpj5WSNPHwU2XZ4Oyj6wjfHvuFukGMjTBx721bZTiJaAOJBffnK
         sdd4Q4hZximuAo7em5q4Hs4AjwS/R+mXkfR6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067960; x=1797672760;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=GJHSuy677mAC27lhsBXvgjJnsD6eU0x6Dh3ej+o1Wb/TQRdQw03LQ5BgKVqs5DQJRf
         T0jgzK6mXzIn3IQOnL4EtlSAcUyL2Z/E/6swBXGByhMTNKF2RyUdaXG0+T3cCCfCGziI
         PFohdU1L9NLmFN2ibUOJ5nolR4ODkQp6WBMD0IKhY/5OqW0lNpSx0FVxCoTHNwJj0LyG
         RqhtLMlm4dSfemFkMCGY7zlQbKnkgqoFl4c9+IyoAnbIpc+FKQyvCRRfM/rOr5hu+LIg
         W7b8UJnq2KbSVbL+hy1QrxkQJtzxi6taXK1A24JDawpt1f7F4BrptjPW+38Tyeg/0NtB
         jQlA==
X-Forwarded-Encrypted: i=1; AL+hErFXQit+NbwfxqCr2yBIpWwrepFjWyAQ1btRavjQo4FBHlB5aMT8h31zwhSCZYnfhMgHb6OILMpy2Q==@kvack.org
X-Gm-Message-State: AB4q+uEPAVsKkRugRTStRQ+jbPlT9lJOavhhUhEtkbrLWLhy6z1f6D1O
	50C6FRnMZiGCpBoFkYTgtnPZW2qWW5062zeoJ0AnCpHzdnM+rmz+JY265LVcn7mhJwE=
X-Gm-Gg: AZFdTZfpMF9HnwXR1dcobVo06M6gsFAQXrAUGNs+s3Wipi/A7nUpozNlgiU+hlxvxQm
	7jeflqo1Fh26YsT9NcI8aqIRIfp7zcBL4IfWioJRF1Ucvbai5PT9MLBlluYx27Nn4XtdMPwkj5W
	siSW6Mof0RJ6/EJ+p1ZmxsRsWoraLFx+Bw0RTiezLg4KrXJRuPVn4Os6mr/rEwzlMdZgzytikc+
	rDS2HwrTep1NrqAfltyjRUrAQ4t57MQUzi10mzZ/+rf07T3bc3OBoDewLG5Sh0BLkXFJ8uvnHdK
	4rvv6lnyrqyP1wczMbpFWl4L6HOQn1YpOTAoked1tTK4uejUwrGWskVxsxSNVARsQMNPCSJ7SAs
	s7Mg9x3Ghr8fyYyazcnm2MXd1XLO2g6Y0dnMqmUTzGVil+bIr4ManCiiOuFKiy7J3SsfWd1brB2
	ZqtvVociuRhIXVlZ+EFMwaDZh7BORh6A1yVCMNM39APON0M238ewU2fYQCvbZmPwoJPHDWGTDHS
	6Ushyi0GuJa7FAEFXA3qDzzX2meSVVkVBI0K2zpPk5euWwuesL/xBZFMJpKr75MgX6yNkP3WYcA
	+J9aKZtbGfrSTGD4nbb2uLu2uaEvO8RURsPCwef39MYqdceyuI7voy0EbzxiAIe+q3j0Qkgfx3d
	b2TJdlUc+mWa2CLnqR5x7oK8zNwCGVs/5e1b1xRVtLQG1nJLO+chgMWcQ+e7NC8e9jPHncBhQJv
	qt+lowjADPkwafQcQgrJr8Inuo
X-Received: by 2002:a05:6214:5705:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-923f5e1c3e2mr21533086d6.37.1797067959960;
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Received: from localhost ([99.196.129.226])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm40907296d6.36.2026.12.12.01.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Date: Sat, 12 Dec 2026 10:32:21 +0100
From: Chris Down <chris@chrisdown.name>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, linux-sgx@vger.kernel.org,
 linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-mm@kvack.org,
 kernel-team@meta.com
Subject: Re: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
In-Reply-To: <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
References: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
 <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
Message-ID: <ax0Upbthl81dNB-J@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E6A8A180006
X-Stat-Signature: adim9nr3kr31wdaixtkmiwijr9cbtwbn
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797067960-6992
X-HE-Meta: U2FsdGVkX1+MWIjC5yUmrQl5ir0YASUTK+OJJbIHIU/5HvdrwrWVrRC5U8Sgi+4F/xioqNAQQ1NBLIJFlqroBLHalXyaujlpPksyr31RjZGFnsQmtkguKPEOMvm5VhepmqTidioOyHUra6iqokmgVmQnpX8C3oSSuVSHR8BQbQ9wpzfv+xhIkwxNjmdNyYH4lC+ADRd3vrK0jbmS26ZWHFQ6AdaXDQhFDkLhpCDW7uU+yZ9QsWw57beMuUBqvpKcoQBiAuIz9N7RQYPh1NJV2XBmsQvtgLZh4yrL5fNXN+a+Ka/68lnM+cRqR1iOoY9x/fQEO+A59DTOswT3du0lR+8SDdOIbVF8k2JD3j25t5dPw0XA8ChTyXo6zbWEVnYFgzqnZtcqp9nTTd/JmTvfP30YaI/XLffoW6doLv6Ja231VZDNbolkX9b7m3fH1NSZWsS/jER4E8U8ftvfyN7MsvMw02sf5RuEv04GBToIInYaF0h0VyxWcP0T7Ejs7ae0Iu4/gUBchYP3cKZgm5aDQlIBdmm85KENpYATd7epVN1Ux8iUQORfdkBjI+Z02ZalkffaUOkUIMNUeh+EEWZxYsEo55fSer72m+QbSwdfZNhpk4FJy1FI4+lZ6uhotvJSiCMe5SrNUUBCOy6gML/7U+2XSs2OXgxZgbTh4KogDXwxkvPKOVhBjSjHHu+v4Km4sQHrrOuv35XyVaujzWSmey9ZvlJ4oys24nNUtv4qqc9omfZS4aLJ79N8zjeXxWEXfrCmZRUzpo82R9v/vbxuyE6P87u7q/T8TFbd2EM71u3tFElZhsebKRmU0mAcq3nPykUIo/azwT1SStlxoABs0Xrs3iFe3NOI3Dsh2FBOfqEiBJYLUV/kO/I6C04WKwELSxxvc0vw6zdyGhlQ9ZA+lE8Zj3z0k1QtiOgU3PSkqu1+Nw7X4LdtG9klFf+I3LrWDqCSD0lHTZzNHRsZZQD
 nahvRdbm
 0jpRYDO4/S6BqmXgxzctRYEqTepAwgrjOuLH2SZhWsluJ4ghZpXKywxxXgceRvkR5e1B46WX/vTjQQS0woHQhP6aANNjpQDaTslzYuJrAb2xeyatqWOgS95UbSO2aV5yi9rbZKCWzOybc7tMktrAwGg7jBc5MFX1UPJdRFGhrVpiuXf66SQ7n6t8JuvuMlxwf+5OGJnmc3ySI1f3qAhjp6geN3w2XCu+vo0zoRWzXnuBCAVCqCtxWwuH3V2Y0iyUH+M+w1z1fWhLwb3ocSqQvu3C1G0rO/c+w8eTePiwPeDpqsDT8JcBhagStnWGtuZaudK3868DK4pjFLHrRnW23RDlg9SWwjq9KZiDm2+TPW4ucECXuxrM2WHf48TdS/qPWcM3+jDWK7ovalMagxqlQ+2ED/DrsMJTREiKId4F3JCM9UjnRkLKNIKZnX0ZzcnOgtZ8qw1iDPjBuboPOEgfNrq7PKYWXt8f44loZQqhZOSIUKtm9jlpbcRD6ZdvdKVplMUVCc33wlzWe/vb3CbB7T6DtkUeDAnE4UwlaUbMLk3Uk9no+c38ndO+iMeR/6TtIYi/aHFEEOz6ubYto44Uh8f+PPISqe9E1lFGLFuAa+WDebVk0hQXlHKpUQrty4s+ZxPxqlTViKLpP9KajHJ8c5GZs8VrMLCutPbTQgsoJR1BqufQBZaZXqm8NYaZVsh2Qy4haGmOM93H2zwzgUHokOgjuGOk5hHb6BoGuqNamfeZLvplj2OssdZJa+BUkTfI9AFrb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

Dave Hansen writes:
>No thanks. 2 lines of code saved for a completely untested patch.

So, I went over this a little bit in the changelog, but to be more explicit
the point here doesn't really have anything to do with saving lines.

On the mm side we have for a long time been working towards getting rid of
apply_to_page_range(). I have just put up a patch [0] to stop it from
getting more users in the meantime which is now in mm/core.

Outside of Xen and i915, SGX is the only caller left which uses it on
process page tables and the page walk API already does this just fine (and
more efficiently, too).

On testing, I actually did do some testing as I noted below the line, but I
take the point that you care about real SGX.

To that effect I have now rented a bare metal machine with a Xeon E-2356G
and 378 MiB of EPC, and ran the full SGX selftests on v7.3-rc1 with and
without this patch, and both passed 16/16.

To check in more detail I also put kprobes on
sgx_encl_test_and_clear_young() and its PTE callback during
unclobbered_vdso_oversubscribed on the patched kernel, and both fired
reliably from ksgxd and from test_sgx itself, so the reclaimer's ageing is
clearly being exercised and working well on real hardware.

Happy to give more context or details, just let me know.

Thanks,

Chris

[0]: https://lore.kernel.org/r/c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name

