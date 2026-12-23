Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 619B9606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxZdujXk
Received: by kanga.kvack.org (Postfix)
	id 0FE716B00EF; Tue, 22 Dec 2026 19:34:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AFA96B05B0; Tue, 22 Dec 2026 19:34:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDED66B05B2; Tue, 22 Dec 2026 19:34:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C17C86B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:34:14 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B417C12047F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:34:12 +0000 (UTC)
X-FDA: 85573375944.23.AA6F151
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf19.hostedemail.com (Postfix) with ESMTP id E693E1A0017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:34:10 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KxZdujXk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797986051;
	b=mzCZHr+xK6MIbw7sDrExxPzFFrthwvV1ToRqwnbJYNWJHYTiLBUxdXXBm7onEtkJjwmkwy
	IMUQNFt+tbHBBkMHcaAbxMHhJkOEhzQOp0OEWCKUW6u3WxXCHZQBbVTkIO7RI5Ae1Coqok
	0wV7ju9dbUY1dxhy1PDyUyR8MXQpUsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797986051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
	b=ySeeGlWYJ/WYvl9/PIrIUeCB+IRUEubhGKaGB2LHAGXUMRsoait71SFrjzubRrGm5Rpzr6
	hC7gCUZo2Vri9820wPggAjT8EtjCyEDRc+KeYIidB0h6sTw2Hw61DP3FXG96fyu2FYeibZ
	HCnrqm0KSFQr67X0BRdEQi+x3kPTbUs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KxZdujXk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.135 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b8ff9ba035so5457237b3.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986050; x=1798590850; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
        b=KxZdujXkvt8y8bNlViMIzuY8YggEzFGwwNLZtIRP6SxE2faIo+ye+d8q4saS9ryxmu
         xS+XhAhq4hImQHGy0UaC7hhzWBPD30GfTpgYnOhcsoJ0ZPlB7HzUMp5F0JbOobW6ZsF8
         REKrv3DhExgmlvkCi86yyop4VFd9TuIvimRw33mUmuW2hTr+B3GoeQxvHmfndCPvqTf5
         8hCzJbrbF6T0YHFAxM7OJDkgmoP8DKu7WcSzDdc336o4915Ii4tyZBFfRBFo/xCnE+0n
         p3+Z78MZdwSDRyaud10CQlEGY0cZkwpm3UszoY50sLfZvnTlQfRDoUqhhHhIlC0UfVbR
         3V4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986050; x=1798590850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKo5VKE5rbJHlgCwj6kQGCGymDVvPNfoPKSUwQ29YT8=;
        b=H8QvMvoz55zH6dZ2DTfdTlWq35eOvEHHfNcZWCaVcItHs7wK9Vvelc5kZYh/Ay1w8I
         qhoneLv0VjRlvVOubmoTmeoD/wV0V275B7oOGXM9vo8+zefM93cy2dxd2DxUQWwCcD9J
         qROwYnwEzxSdboXi7yGD2j4xSK/9O21bEpYGNEsNzhFBoSCMgts+hD9BGu+Fe8KjDM0K
         wvj2cj1LvOcwy6GiPqPJTB8/FLEA+3/F9hIqszii8s8hkOue3MfmkYQjrxl5h+/XrAas
         aXcUTLN4DP0CE7EDv5+ABDkiAI1t85tVlMdgROVbeRcduK/5MzJhyA2yf9pubiXCwS7B
         3LLA==
X-Forwarded-Encrypted: i=1; AL+hErHrDPmxY9SOTKFaUIQj0hhIwcD9Abp3jjctYtA71jWUFYd/4LWbxanxZdN26cHxG7c6tZ05vnwQgA==@kvack.org
X-Gm-Message-State: AB4q+uEGEF7VMXzBCYxxYDSr3qlPRnNR/FZ1cTWb/yP3/w2GwSskPhYL
	wFi7lVqfvMj/RDxJNfUFG8WzlO27o30+/DF6orT0dEUnmFOj26vDhMY=
X-Gm-Gg: AZFdTZeYUgjuVFD3GLl9kxjuZWXshKdle/Dn+24WDzR6gjlnI/DyCM7H0RszemkNiS6
	3WVm8TCFYYanuSf0XeCkL+BnGPg6QcSZaZLHeyhzWDyL/6Pvd6ueJMs0P+rIX4BN1U/5a3rOi1l
	MR+XXeF/MExh4QSAslorZMyh1JFY38TjN8aAJB5HkgZep7toIlCFnMMHc+c/gmkMXcYvXeo9BGq
	TsfxMNSFsDB3IdJLlQD9cqe412YiWbgQSF3jYbQdBK3pRRdhvtH4BjNf3ODcGZXf2ZZmbMKd7bc
	XMZ0Uzt3979EjBlLmBvR6lMqTNGD5gQGDNoDE3qyplh88zYNNFkaxfFmK3nqxi/aGdmlteHPI9+
	ic0jn6FGhi1NaVHGuN8cHdgd9Z5F+p+trWXlIbaj2q+Oot5wu9LcK79THGNyCMvCxWAaJ0567Rs
	J3o6XR/7uJhgbtmZ5C/NP2DjaOpcqWikrdpqY0fciRr5nko5APMVgZaDLJnngkeoiirWMniPneT
	BOoAsRdrsvqBT9xxDsg4sArszTHyMUfVSB8DucQ1N2CHlFTcuFRj6oYhqohb+iGKPqYuRa9Kn96
	kNtoHvB7ZouZblJO6c2z+DM5M4vRJe5cOB87U0T+lky38C4EmtCJy/QVo5APu8pYbTVFJQskukp
	jW4FQTSUEzUD4NsqCGw==
X-Received: by 2002:a05:690c:e198:20b0:8b0:b1dd:c096 with SMTP id 00721157ae682-8b9192bf303mr6926067b3.45.1797986049836;
        Tue, 22 Dec 2026 16:34:09 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm54487267b3.38.2026.12.22.16.34.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:34:08 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to node eligibility
Date: Tue, 22 Dec 2026 16:34:06 -0800
Message-ID: <20261223003406.99366-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220223325.111961-1-sj@kernel.org>
References: <20261220193706.65209-1-ravis.opensrc@gmail.com> <20261220223325.111961-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E693E1A0017
X-Stat-Signature: uksdp1k8e8kozeraqkn1cfa753wjmc5a
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797986050-737437
X-HE-Meta: U2FsdGVkX18xJBjWJMsS3Kh5CQrBw7dd5bB4egnN8hLAiHNvxBO3Gv/lGGMacRTuchxCZvmyrdMJJM5kUilm5hkjhZYKhlc4jjwUCkZwXFFf1qzG55SmM/rh7KGhEGuKddYq6YD4g24kH2axffXTSb5xg/y88jr8vZIuXZZ/SWouDhufYrTAJDamdBkltfdg/02B2ug9YJj/lzRCrBBIKwr9XXMtqYK+yTs0KxThdNqohLDhcQopAW5RdLCrIvSj0E/t7kDGN/oYoy34p4EbgqKmCd3eTybkbrzTSHu9OxSwNW1HUOqMmQqYgga9nPVxpN0AvyxSKyHujuDNbsY3zHM01EtOSqiwHt7XRLRl2KrewtnAoL8dKaI9bxnr4c8O4b/cL9XIfRNC9P3Mz+Ykqijgzobyxe7regAlhuDkp1q3UeizK1+8yLCXbH0eelvjlDKgbGKuDwNzlohamDYWWk7WkSbLhhyEQjfteIzpays6pK3Cx06Eo8QIoBOZjouw/U+rVlk7sQExaR3LYrcmTfmDU4qQwQ9AMH+swX4Zf2NQH0B8hX8Ks04t+ivZrIjn0CRjf4HRrAYCDjFVvvgPlTQ3DhvPAd9/51Rnld1/t5Gv5BxH0jEQPFZFNG2Pl35exeJWpVAWUtqYRxgP7aShECY9O4IgFiJ8lxT8+6tlDKfuRV+d8lBXB9LIk9D80DHnQ59NUaajYbuk9O98Jr/5ZlKTGXbrdlTe0F6pzLUIarLA9tarJfJeng/yWMwFTUH7otZRDBM/y5ezc+inGCODg7hUX2FEAn/XpFE6mmMZ0W5XvyKTaEYyGRjYPjbbLAe6Q6PET3CmhbJRDJI61wM+bbU7928+pju4EL7oNFC6YFj3nqoUjx96qC1ROtiVvMgHSs84P6gtrDERKdKcuKUh83nyA22n1jSRYW214fTpopjgcwpxJ5cZf+l8yW2PBbet+8juDhcFi34jfWnZqAV
 0QQ+SKrj
 laU+jHPXh788G7au24U2X2PVslUSwoTR0r/NPfL+ysaizuVm99xMMvYkgXRQpOFhofpor6p0VCt2gyKTD3LzLwAv1VCySeCsnI2rDX7g4czaxTsrZ7AgyZNcQokdUQ4Zl3IjzYw6GJVOqza6QAVcT59xxPdBO+MexC+y7NMII+I00Jw3EctFo8fKDSWlC9kyNxnEL9NhaQJl2vDE7BwDTHXb6vdCsJodfdHbkBnQBaFOtWQGxOE08w5blnOYKl3+5pmmqONw53VPSgpzgth9LF2tK94EuD/QKtnwE/NYCjFRAIlG6iNhAgW9OhnCKxrCYhTUHegyWU9QRbzeJ8vWza4hha7meEO2QoSuNq2r/gNqVaTao9nIgoNDqJWZ79Z+oZ+gbxQLv9XcjWta3JQYFGryJInYj8Ef6beSrHnLIUN72EJccKpDWE/TMSM+v5qcgQq6us5qIMlDQDyBDF5+JZseAAMq42Gw6NucB29PmlXsUWuwD17325Eim+szFYFZMVrt5pAbyV42DTtlybzuUm0ah0GSWFhvV67xp8WrUDIhfHeiyeALIOSIkiE4ElJ82EHfadKvzFXmhTW6CrU5XlMkvpayH6E4bMStXWFX3vtiy38ToFAb55aZduNfXdL3zTeXkehpCHs++WqHBhRQxE22LFdM2/IaqeixlpNC/uHirG54GZ+EJW/JOdTD8TSU9LBexzeN/mZAmIktdzuTLAnhMcfEoDBaJfxxVTfBU/5Ch1C1Jd/i89rx6UQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> An age_ms filter can also describe eligibility when age
>> is expressed outside the access pattern.
>
> Maybe you are trying to explain why you suggest applying core filters except
> target and addr filters.  The intention is unclear.  I'd suggest explain why
> the core filter should be applied except target and addr filters, in more
> depth.

[...]

>> Operations-layer filters are excluded from
>> eligibility.
>
> Please explain why.

[...]

>> Route the shared basis-point ratio and quota-score
>> calculations through overflow-safe helpers in the same
>> patch.
>
> Please don't.  Please keep a patch to make only a single change.

[...]

>>  mm/damon/tests/.kunitconfig       |   3 +
>>  mm/damon/tests/core-kunit.h       | 240 ++++++++++++++++++++++++++++++
>
> Please split out kunit part change to another patch.

[...]

>> +- ``node_eligible_mem_bp``: Ratio of scheme-eligible memory on the specified
>> +  node to scheme-eligible memory on all nodes, in bp (1/10,000).
>> +  Only LRU memory is counted, in both the numerator and the
>> +  denominator. Hugetlb and other non-LRU memory is excluded
>> +  from both. Eligibility follows the access pattern and core
>> +  filters other than ``addr`` and ``target``. Operations-layer
>> +  filters are excluded.
>
> I feel like these are too much detail.  How about simply s/ target access
> patern-eligible/-eligible/ on the original sentence?

Thanks, SJ. I'll keep the eligibility patch focused, move the
arithmetic and KUnit changes into separate patches, explain why
eligibility skips those filters, and shorten the documentation.

Best,
Ravi

