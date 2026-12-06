Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E04A4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrcvLk1u
Received: by kanga.kvack.org (Postfix)
	id C28FF6B05C6; Sun,  6 Dec 2026 13:52:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD9C16B05C7; Sun,  6 Dec 2026 13:52:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEF626B05C8; Sun,  6 Dec 2026 13:52:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 91E796B05C6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:52:58 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 207C54087B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:52:58 +0000 (UTC)
X-FDA: 85514455236.23.FA032E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 73E4A180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:52:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrcvLk1u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796583176;
	b=XpGwiNfce0QmvOqN2n5OR/JGq2uzySKNciRSXYY6AtbkFcNbthj1yMsQ6Q8tSD0nsIzZR9
	Y8mSDVJA8LAadsNh6V9SLKPiSuSQayl4j8HcaJJvVqKYGJDlzS1EneJQRh5LEM8J9KLcgr
	lQX4oG33IwtkMLkRYU/hR5apuBLtklA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796583176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WPcP6GOtQEk/P2/wXIMoMXqgTn8jEDwXSnhOiWnJChg=;
	b=qUoEdJiNlAgJB3CKQVQ/DZqeocEss//UP3WqI84LplZvLB/EnWMsn1YU/PS2elBxadH3iH
	0wymXrwJ98tSmZPrqF+VsoGSRVih1EJpyKbJO6p3yH538DP2JIGEeX8LJ3uYwtB4xpkiOx
	uHkwKOcMOYueX5h3a0KSSdFvIB2pv2U=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GrcvLk1u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F015060D0E;
	Sun,  6 Dec 2026 18:52:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4D21F0092B;
	Sun,  6 Dec 2026 18:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583175;
	bh=WPcP6GOtQEk/P2/wXIMoMXqgTn8jEDwXSnhOiWnJChg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GrcvLk1uBg1yt5SP6PCQ0c9DM7M9kiChUbQ6a2EoL30iVKzlUn7Ir3WHPsC1YQHCh
	 TOFI2KPOPPjDHFfHJU17nSsLyU6zu04AV+pLbgu5KWTnYzpdre2Xb4RGTrHS2fdniy
	 1WUexeuTXS8oSZ144YUg16fLLD8qPPesH+NgYym1rZeYYuCMYw7bawPO+85QNw450E
	 h0XbrLnKEJX3OxReQDofqNc7jXxDrfCoMF7F3TCM/u7vLQJ1/64ftPFZbrRu03sRXP
	 Ugg7zjiKvc/1E/65PLm9cQDD+0XgpvNXpGmfNyNv3ZRC5TbqgzHVtpK+sucYqZOSDP
	 5JJCQiQkZSojg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Sun,  6 Dec 2026 10:52:48 -0800
Message-ID: <20261206185248.86941-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206095226.310682-2-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: u477ez6uysqt3togf3mrzza5ejq5y7ur
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 73E4A180003
X-HE-Tag: 1796583176-691382
X-HE-Meta: U2FsdGVkX1+fI4LDbwo6+ojyIwZ8TMkJC5lwusiwJ6LmO9r0v6rn0EXsYuwUr/ldMKSX3L69/YacpC5gwcziybYY5k6aClADTIac5RNONi64vu0THWu5p+jyMlF7KG0iJmI48UlIlWjY/D1bFssxuxV5jHr4suWBHju9zKoF6kqKC2AbnrLCBNJj7UXLlaVDuvDM65NC5LF0OPiGXRLOawG16re0th0Zx5GXe+N4sl+DQNoC/030EtABJS+ITvZlDr9yZA/huQZBaq3SJzd1DPIquX8yPYiQqtl2+jsFnlki5Xae73R9UkVvykyzqQQhonnAz//l0ZFcEPh8fZUihCOzr8QlqnlC0NGeQ4+cfrp6ue9J8Eak3arq/i49RDW9GyKy+6KSdf0c7KZ9wKWi3W/zQcfU85D/PeF48u1O44GAe8I4Xn3R3p/9a44ChoZGIMYzuEFbgeIUOlQhaRQUvBiIBhi0IP+Uq9P7NqKa8alAbrP4JwepXFDBl7onO7BlF/ekFVSziI4z6dd+ZXNkXjFri2a9a7iYlmpES8toCbF5L/XMYvf8/cnSg3aMvnvbkDF2bL/N+qYSTIYmslFCyiVSPKllD8Im60M8KnGP80wbEkMeayv8mH7XU8+lnrlZWlsNrI+kz0Ow6PnI2zaofsLiiPqcspWzFF9BzhDf4IdlpyDJlJQAuUe2t+KKQejOaVb7O2mX/97c1/ylURMuppvJ6eQbqrUD7qsC/vkEJ/aXUbVk7zmxymoAEDqnIyZMuc15YiVudxkz/xfv7aH5UlK0EJYwCkOjFlUeL2l7I3pTYlLtmMEG79i5xaUJC8PTsKlnecxVPtDl4zNOgycyaPOTz3mdfgt1XlRGjJ1Y95NxBjxO5uyhruum1NKBh5+5kNtDm7Dgb2o5GspUT10Wiw74zk/HGJUEKaBRiiQoL1fbeH1zAUHi61oBZdX1kEvK2TP6MKVsGBTM62O3vrW
 0WlSxkdy
 ywUs1+UMfb1KBpo9Oag9eHJe7jKBDdN2WXYXwvyxvInAovqxRSDoY0YBYA5Z/j3fiZ9oLNKzdfhrlsEQ9uJUfXYTGSZfeSgAy/mURowr0HPLzvGciR1M19M7JWODyOCQuxwxFJsB4ak18geq8NhHdt3BMRaNcphhps5EowWU0lRJkDOM1fFO2CidLHHKvUCkh8+IBxWPsppT8qu/KtiQ36n9LUJvkg8DqppFjevs8kc+e/j754UzHIHNkYUEYNq77+y7vIvIIZVMiII0PTTGwnQ2YghNZd0N8PLEklL73JmwYhfI38QD1aoReX1q4CN1QlYGhv5gg6jfGRx6yj+hGuMreCioRXmAKrYbfyG9xL3VJ3Epxkmr9pJn8fs77i50j+xS/qIpYv/hRapiI1tDu/0b1AvMxn7W0mmp+htOvNUzF/u+oM0DLbhEUppml2khxuWJmt5+Up/UobK18lj6jiGGWSvWfV9yUzi2u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sun,  6 Dec 2026 17:52:25 +0800 Enze Li <lienze@kylinos.cn> wrote:

> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
> 
>     IndexError: list index out of range

Crashing is bad.  Thank you for finding and sharing this issue.

> 
> Check proc.poll() after the loop and fail with the child's return code
> instead.

I think it should skip, instead of fail.  Also, even though the access_memory
exit early, enough amount of snapshots might already be collected.  Failing or
skipping without checking how much snapshots are really collected makes no
sense to me.  Why don't you check length of the collected snapshots instead?

Maybe we can skip if len(wss_collected) < 40.

> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>

Should we add Fixes: and Cc: stable@ ?

> ---
>  .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> index 36e7ae5f826d..4d81d4245b0c 100755
> --- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> +++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
> @@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
>  
>          wss_collected.append(
>                  kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
> +
> +    if proc.poll() is not None:
> +        print('access_memory terminated early: %d' % proc.returncode)
> +        err = kdamonds.kdamonds[0].stop()

You could use kdamonds.stop() instead.


Thanks,
SJ

[...]

