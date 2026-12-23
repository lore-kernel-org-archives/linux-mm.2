Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F145606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 00:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XO6phVxo
Received: by kanga.kvack.org (Postfix)
	id 8215F6B05B2; Tue, 22 Dec 2026 19:47:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D2056B05B3; Tue, 22 Dec 2026 19:47:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C0E06B05B4; Tue, 22 Dec 2026 19:47:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 47C006B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:47:09 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B7C281C4C9C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:47:08 +0000 (UTC)
X-FDA: 85573408536.02.1D430EC
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	by imf30.hostedemail.com (Postfix) with ESMTP id E933380004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:47:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XO6phVxo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.137 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797986827;
	b=kWpcE7OWl/hfC+l+WCItFj9+8QXFsFyvnPmmhsnNQ7ja10Oj+nru5Zi04tEBD2tg+Qiv9x
	VI1tXbrjmPAUaYnyfXAUzlyhpnVmwYlT1WajnhA1rp2O7MYulBiLryIjvUKgMHDxF7typh
	JzTXDoDZt9OlB4MRYMtSSDhlwizLhFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797986827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
	b=y7Wt7YhSQ9WWzg9Uqjpx5UCATMUkjisugU8qi9zW4UdPz6Zfl4XqCF9cqjcdOwIICjcybz
	UDFHDo58fBY0pPsgGOAuqGaXNQ8v4eIOYhDxjY+3Nkq0AhbdhacKr7TTUBN0xtH2Ck0UXC
	iecTATwEWTxE1ZAVNlZzgNfuABmd68s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XO6phVxo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.137 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f9.google.com with SMTP id 956f58d0204a3-681e15ad12fso376158d50.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986826; x=1798591626; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=XO6phVxov4KBKAkC3JC2RKToJeJ3M7V0WlDUoIYAyJurxP3GCz2LZto1AI04EwxEmD
         7JuOO4133q177UoR6R4uGZpjEh+Zf+jf4Wy1BRZnTt8dJMikoKBiR5RIIHJnE84tBYGk
         faFTVJ5ojMAnVfjoM0uOuE5mQzqT6+uevup2sn6Z+Un+cGjHjhLHCcggF6qqUQMvfC7R
         vrACFFiIvMwCBZCLIGpDfP3FTj+Tkw5RCglio3ScKLQ7w3V45dPdZBJt6AE34Eidxuoq
         Vrwa+MUgHGmF/J/CClH6zui2QUL19Ug2etbuxvNmC6Svzz3C8k/opvYZaCNyfDmnOgvE
         jOuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986826; x=1798591626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqIy3lBLMXG5p1CJ0KIGLW6YAJt9i+kiwGLwbyLy534=;
        b=gky8wkIExiZvuQI1aCGI0sxgMtRrsKXIn6wtoeK4thd1pL+r2eZJKQW9GNfll7ufkT
         DmONugcgFSbD9qk5K3d4HjA4JolCO9HjUaSCQYCI3fS2GAoqOzphamPl9oN5MEPAMvC/
         4j1yIRjLCb1puKFmW6ypMuNrN4/SiDtH3w3YAlFHXhV6wQOKGiGtTyktdrEAePhIi3VI
         GgvBIDHKPZqD4XDFU6URhfEjbnJb4KyfHrwKuz06HIml3uSgiwhlcegwqlFcGz8UGuaD
         Zdr3HBM2EZ3hmap8nwOULIw2/u9l3ttw0wfJkP88BIiMIj8gEok3PLWdRtVoELjXf8zO
         nmBQ==
X-Forwarded-Encrypted: i=1; AL+hErHGdS0e0FeF0Y6gri3JW0n6JFfDzqnx/TOYYKgEVr5thuAMAA6gU89PGyy0E6OLeYcto5V0udKFtQ==@kvack.org
X-Gm-Message-State: AB4q+uFI3JojuJYF4pTdA8kC7YFO+u+tDcytaeLnP6XsDODTK2oYkO96
	trzi7yPfH+VDCHQ1DWXP34EO+OH2NHPwBBPGwVrKSVvjwv9q5TusSlk=
X-Gm-Gg: AZFdTZe9xWkicK7ZaiIDqz+sfXp+BLbhUfZF4hWo26Xn187zCMOHalGGfQE1Q7s+d4G
	wh+2acqYSw8aRvQMlsBy5FxsjxNBpUe+qjA4/kXFMsboEyx7C/HvFrxjf+x5MaOzYwpRC50z5yH
	5h8BGpPen7mDtMf0Zbf01VwwZMDrO//Iprrt+sFWs3U4zTU18c9g+w21npXAj6TAkSDRbyPdSY1
	UpNY8NrA3ToF3T9qz2ctdHVtMBEJQpUz3Rz0ctNkeeslsLal1/HhPtasx9yCxyM+ghBRZt76Vwc
	LatPGb/mJfNTKyetVWlniM2VhonoRreC94mSnsY+rg0OGFBpW//y394xFSwhRpHehwZRO/QujSU
	5W82hA1nDteu02y4exwVTYeQqRMm5NrNI1pZ8i+3SvBiuW4CdyNhmAqdbXz+LG4iYCvuMxFrISm
	OOqS3sXEjrhJsDeyD1sdEuaeGGxaIU+sLVjtl/yCoOSLM0N+v2mzvywQVRZ4ucgJOjjeJ3eTpXI
	u6TKmKwMsrrGc069SHw90NtSIFrhCe+XzincKGOV+Q8G1uiP5bJj0Ve+MJ0ugLCXuxZ4dtN4m/G
	oDvQsJNciLAOk4lGpLkd4tqYtO0vo3+Dt6QEpueyxTn03yUtEqMJeK3uLBTjukgkyNQ1nP56N2u
	IX0X8iJHgjv2XMqirh2ABkrXH46KBhFP9RuQ0Ji1L
X-Received: by 2002:a05:690e:13cc:b0:682:1116:dbe3 with SMTP id 956f58d0204a3-6821116dfeemr1448059d50.91.1797986825909;
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4383429d50.21.2026.12.22.16.47.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:47:05 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Tue, 22 Dec 2026 16:47:02 -0800
Message-ID: <20261223004702.99759-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220225447.112200-1-sj@kernel.org>
References: <20261220193733.65292-1-ravis.opensrc@gmail.com> <20261220225447.112200-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tgt9q3t4pkzt7pk8ba6yrqz1jft7b358
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E933380004
X-HE-Tag: 1797986826-805692
X-HE-Meta: U2FsdGVkX1+jenFQ6T3MklSv5QjqVN9e3VhwSxQvxl18AlVMpR23w2z8rWm1OukvXh1iem8vOCRDefiYvknXIq1Vze8VjsUQ8TT45VkaWSOnY8drYjwVlOKBdJ/57XzHVp49YLpQCaRDUBfGc/8mcli8lYi50HcZI8yS5RwRThPeyykTgNHJyAFeWdDLfYRBcaGfDEXBlr3KqHChL5re2yR6wWxMq8rxifSXh9FU5WRVW6gzUuiaJy09ymC/2MG00yWhHAOeJ2D96vOsA6Lz7B2xd+MfM4FgSisWkAdUdhpN8h9jBamH2ih/EUeik3bJuK+kqk596IKKQybLJrkrKghFMHF81gEidrn1tS1H38CUgJSa0vfdu6KOhQKw6hqSUMyeJW2GctYAoTyKEGUI2u8/D+j1XQBEbLrgCHWnCNv5Mo1/nc6v2ukFgJAg4pbMjYfOpBSanMuF79Na5yeSLEqCEvQAD5O7Uf3QEI1oH1dSM/xEhVUiLpti5wuODg1Hp57kxGN1JmT+tb76J9FGFFSxzqmz3KA3VESZV4KN13SPfF53GffHW6vbvCcV+JAK12yWlCe0ySqgqhtt6GHoU0klwAlOEZZWEBRxNnuYocClSzwkSJccFQue7IYg03EFBysuOTEB6Z3YE9DuLzQ0DTA/2xJHuRk1WYEorD14mXj+/PVbPEdryab0wdg70xFBOkKjomDAGoeKCZDjDAs/dxl4VLifez9Y+LXT5Y/GOvcFNsNKc9HNCpvDTJqgn4tYlTbaPx84F/lTo9x8vB5wygo4U/5OA/j87MtkWOHXm+/ibDzoLsUWDIO8E+C/WovVIojhdE9VLBfzl6V/YWGs57s2nY86gqIz/Xgpg7oKSKHGJTaE27iunUns64NwVENUSIS0LgwpldwGGY8HoCFh1ZwLFMIg9tzZQJ2h7FPzANCWX8Xwx7Fb04IQkf/jEKtA4BHZ5C3rBArLjtyzirR
 jF6Cd1Ug
 /shhJmMVnlkJcP+aBcOIj+B64dZptWWXC/ouHVhdQzEGEndd0GKlsbP5XT71oL+/MNTx/txhs4LZDDkR0PaWvh5B2Gb31EaucLzTbHXD+wWRFehIhSnqh/TD4jcUYbGebS8z54G2s/POi/h5MFZELnamlR9h5qEZ4BlG5AFlifo2h2+TRTtwoWyv2raj8wobd1jglaFan8Aq5zkxzMz1G+BoiGDRw0T9IGUKTBgYs/aBT4zofVnXDh8FQeQq3KBFGdbqET13UoeDa5T4orhL6hqOCYEi/bKT2By+mA2K4A+fMLuRrskIqpjXk8QXXeI+Lv5TYsDPdm8336H4FT+SORvnxfXW85s3oLrYdxztg38v1BMT0TgM0YN0fM1ZxVxmk/wPMMZUSkD8Z+BHa71/TGuJD/PeYihi5zY/ZWN64LeCk8RbJd0HFqYXqoGK+STzCGD8XZFdz4kbWc4xrI6XoB3S3PjgNyoSQkMHQtyA0d6xp4r7EuboOF8Gdl3mANOVy7Dt5OyBsBL/wjo6b7iwIGuI/sMQNUbZdVvqmCbjGRIFVVs5nMCaPI/JUQs+ACvSSnX4/idMcpMqy8ctyR5zGrRAbLQrpB2f3bWPAPpmDOgZ0yceQgSAO80hrBNiV+BlTE799VW1FW9VhzAFj3tHxKshKwgATASOn56Zb7YLGo5SmVEFwQbe3mc+zADZ/DrJDcZmKc6Yxm/GHS5twPQHL/IFTU8WNmov5aprcd1EL5BMdoUAupnBKpqUSOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> This remains a prototype until the ABIs are explicitly
>> indicated as frozen.
>>
>> Questions for review:
>> - Does reports/producers/<P>/ align with milestone 2 for
>>   hardware perf samplers, overflow PMUs now and Perf-AUX
>>   later?
>> - Should reports carry cpu/write fields for probe filtering?
>> - How much naming should the kernel do for perf events?
>
> Unfortuantely I don't have a very clear answers because everything is subject
> to be changed at this stage.  Hopefully the milestone 2 completion will make
> things clearer and stabilizied.

Understood.

[...]

>> Changes from v5 [3]:
>
> From the next time, please do following though.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Take time (~1 day) before posting a new version after the last message on the
>   previous version thread.
> - Add full changelog for whole versions.

Will do.

[...]

>> Companion patches, posted separately:
>> - node eligibility core filters v2
>> - damos_quota_goal tracepoint v3
>> - report queue helpers/tests v3
>
> This is unnecessary information.  I'd suggest to drop.

Will drop these.

> I think we already aligned on the high level direction.  And apparently this
> RFC is not changing the fact.  So I will skip reviewing details of this RFC.

Understood.

Thanks, SJ. I'll keep the interface provisional and follow
up once milestone 2 gives us a clearer basis for review.
I'll drop the companion links from the next cover.

Best,
Ravi

