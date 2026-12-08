Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5584C606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfU0v0gw
Received: by kanga.kvack.org (Postfix)
	id 74A7B6B05F0; Tue,  8 Dec 2026 10:11:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7218D6B05F6; Tue,  8 Dec 2026 10:11:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 65EFB6B05F8; Tue,  8 Dec 2026 10:11:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 460C26B05F0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:11:30 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D3CF8120C72
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:11:29 +0000 (UTC)
X-FDA: 85521154698.25.5A9015D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3BA99140012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:11:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfU0v0gw;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742688;
	b=ew55HTCed0ruXWyrtk/f/mXgpRZF7x12nHWDDk2jyPn9S1rIOG19IdT+X8qD6mzfa/+hCH
	7xy4eng7zlxyjKnb+9GbtO0CbcDPxkMRGeqTEzDPeL1Q+dn44dqJOPw6/vX1G0llCjoTz7
	guCn3tnBIknWXNRkv2uZ1zysglbRCPk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742688;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I5WX7tlctTFYzu+G2OhtVdxAKFkn2C9p1J07r79XVFM=;
	b=NUdD/Zl7XFA8+ZMZAmGI/ft/bjDnBNHJi8y2Q5Vpidw9p+yW4vyrh5nR5aCKu9ATdv9DZl
	SSaF0rOAC4v/BE0dz5a+zkaEDuMxuM55VytTeVUTb96f7iIZujDw0mkP/D4LGIJvXt8JN+
	72EjQsq+yp/gEey3Uwz7CkR1a1yWVQo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfU0v0gw;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A19A360D83;
	Tue,  8 Dec 2026 15:11:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234A01F0092B;
	Tue,  8 Dec 2026 15:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742687;
	bh=I5WX7tlctTFYzu+G2OhtVdxAKFkn2C9p1J07r79XVFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lfU0v0gw9D7tqRw2G14lYbrR5CtFJpmNqBclFODX240C2yCKUeJLLobHvxxi5QHak
	 ZDVDoWoSNpuhY52/c/VuTGCX5YYMJi2kMIMFJGj2wB1Qn9dPsmGT+Hd8HwIcm2aic3
	 Go8KEVW8FAc3PHg1qUe57yhwIANTySvPTVvToJbZEZE6yvTHyCyBlsLYPY13wU+To9
	 EECXyofu8iSOTrDzHfrw24BcpwWDXWF6//V4Q5rRcKuP5w+nqB6JC/1VhBB1Etl24E
	 uAigv86U6MEH05e42pdOvTiBHetoZFzw9vbt2O1KOxqcvEH2bJFJWIjGACdyToWEF2
	 1hVbA6gfDOxlA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 07:11:00 -0800
Message-ID: <20261208151100.95247-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208022729.135613-3-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3BA99140012
X-Stat-Signature: 57j8y9bbo6d1bmgfhajd3ufok9am55d3
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796742688-48369
X-HE-Meta: U2FsdGVkX18M868jWQCLmp8R5XZQcSJGSOOHXuzCIO6+kL1mUg9fKvC07TitMp6LOuRIs5uPJm8JYyscoXyFml3HmrQ0XIKHvzHKKNYO4tHpU+xSQFWuMIcarw7dBB+r3tO3q+WDRF1jrSAZLWCipmo1Rytyvnl4N3y0237VVos19aQLQmZLi1kZ0K8ZnSns5yn3mAUupAFfrIHxvxbeXCvNj+QSd06YcHynEmnT3yhHDMsgs8hXiuusSbnio8jhBX8IdVoUoGIPMn1iyIsGlW0lNi1wNSo5bqz9+4atFUdmXH80ma4Bs2SEqstWlCXvmXJTXsM5QQzWLcmRENQvUdr+uJ3+KS6OT/9C99XSZ0WJNnpH3SAv9KlU8+dtlognbp8S5R0iNa1Xo4q0+le4FakIlT3YwyNzLTjdRt/9BGT9gWHaPk45AhHzjMX6/fPTH8hAtxWMX4Wpen1GECcAKkpcaAwrs47KckzPz809/cqu41tFH/6Z9LY8rfVKDMqTdFL5T7dtvU6K3tEk+/eLMkD1tmmbqyTo+Ln9bcrPZSUb2EY19Gn5MOgeRS8XlpxeoQ1rHCO/80bnREs2Trg6/43GOXbHfilErZJDvdgsyI2zKUjLfSP441YRyaYWi9p9oYt/mg3EW/HOFipSY68eLugk7/jMfJnY0oLkm6vRx00qBdrnQniIyfVODTN5PuIApmdGB+COx6DwRjOi/DcW9tI0rgbfdXL4UNyA3ce8iLsR+v2hrTzU6VdpHic7UOybrRj8OEGklxTVtyUrD6y48kcsjO9TwEuSYojEctup9YUbvOHEOhTjn/xyat86Ka/vuA1j39IEDMX9rvI75jspu7PH2LTR/xkUgDsLSLoiApVlARQTOi+ckJ9PvL0dKD5WAq5OIxUN1SIiO+k7cpqAC3hGKtOpG/D6382Qbdtpdjrtv8no+W6nvKEOCkvL8J4SxaqqRkZXDu/F30TumDK
 Vz3YWyqd
 oIrATulLqJYrPZdSv9ZLlvKmClExElQCBcQehDd4nvUCyV/PSEipxNe5NqIOiWvHfcHM29X+jp+vtPjSCk8ROlNLNjNwNb9BZ0MoV18csioEhQ2pYi52r4/fIgvJCHY7LD7JQtKVPmkfr/lnmKeHvU0/DjXBuWLYAPll3REOa3tHH3jbIz5ibM8SEQYdcXffT4USeobY4UXNVRw1jY5Ao7Hn1yT6SdNzutdFVKHln4Fwf8Zu3EhN0C65yMH9azscSOlm37KYJBChcZPigQTTmpoCwbLG3X02XlEFcXw0fS9Uzg64lz3TlUNfKzDUPyMvYl1R4dCfh2mS9+IB6Jq9Iil9weVUKVKHNloJ/8aSAqzsvdqjwT8kSGJuXFpPLMSJQ4GLvAD0gxD03lPuHt52Z3PtzMluiorScIXbYIiqu2hkTpMmdSWrZCCNCl8Jg3ikeQNz87ioc1MnEZwpVTRcNWO9Xm7qfXd/FEHLktFfk2Yldn1Pk1hzi5X5gjFyuV39KhdEQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Tue,  8 Dec 2026 10:27:29 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits before the first update_schemes_stats(), the
> schemes' stats stay None and reading nr_tried at the end crashes with:
> 
>     AttributeError: 'NoneType' object has no attribute 'nr_tried'
> 
> Skip instead of fail when any scheme has no stats collected.  An early
> exit of the target does not mean DAMON is broken.
> 
> Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/damos_apply_interval.py | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb9..0c8b4b7f9b1e 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -49,6 +49,9 @@ def main():
>              print('stats update failed: %s' % err)
>              exit(1)
>      schemes = kdamonds.kdamonds[0].contexts[0].schemes
> +    if any(s.stats is None for s in schemes):
> +        print('scheme stats are not collected; skipping')
> +        exit(_damon_sysfs.ksft_skip)

I'm not a big fan of 'any'.  Could we make this more stupid and C-like, e.g.,

    for s in schemes:
        if s.stats is None:
            ...


Thanks,
SJ

[...]

