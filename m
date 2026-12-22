Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 769D4606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZDQAKdMC
Received: by kanga.kvack.org (Postfix)
	id 871D06B05B4; Tue, 22 Dec 2026 14:02:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 821CA6B05B5; Tue, 22 Dec 2026 14:02:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C24E6B05B6; Tue, 22 Dec 2026 14:02:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 34F7D6B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:02:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9AB491A03F3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:23 +0000 (UTC)
X-FDA: 85572539766.04.1C3C60A
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf03.hostedemail.com (Postfix) with ESMTP id AD0B220016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZDQAKdMC;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966141;
	b=yk1m4f2Wc1dmYIKmxbcveZqFUzI7q8HSw7apNL6py64+pnEHH6r3lwv+Lon9EmD3qxwPUF
	6JHTWvjlpllEoWlVkZq4rvrHKBxAG7X8UG6IgdjbEt9IDi9SiAOy+9yeHuHQetHTxoyVmY
	wp8cXwif0DJ0baQV869M38jWYbhEC6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
	b=RumeQU7mdGXL0KiQvG30l1r3Eii8g9ARxT7xvA0AH4yQxdQzbr23O3kt930JW/AP7wL6OM
	YG99UXhIBdpALwN6b5JQH/LcJRubOmL0Pc31BTT0M+JJhvonF5dzpJWzIDYY2xGmRNMyx+
	biTG/27zqAsgTuCRehInKnSxX7N3nGg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ZDQAKdMC;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8495695e9.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966140; x=1798570940; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=ZDQAKdMCugaLP62HkzCQkZHQFcdzT0VjFs3clDvcZXiTHl3ZFF+O+ZDlLlX6p0ta/P
         z+Q0huCBlTVKQY7Zc2FQaQp6fsD09otoD8WyjU1g/B81vB9meZcmO8jOjuZp62Abi1u4
         Gb3Sizy/o5bCjKs8A9n5avd21vghYss8IvU/U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966140; x=1798570940;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=qYO12xH893hs4Ezi2Z7PsFu8gLxkM3sqMEU9QZQ8GDv118BQv/QotvFik4SmkKkIvG
         84y/WehXlE+MOEuZYkFTL6t0W2v9No77lqD9Po8l+UrXpkCQUPA7GOJL9L8tEeDlbQRF
         4lF1zFmD7VnbdEgSSHcz1Dfw4zl6TWK2ext/lmG4ran0ME+bzvG1oTsLQpsZLbwUQOUw
         HL4o+S9ECM7rZLwMjuCoTKv63fCvCpOEp4uz/B0Wz6+Xtq45ELjC2pzySDW3H/hdgLel
         Pg8fyZpLFLT7BHJTU5AnhqRzYbX8xt3mA2qOmLi4W9YX6+7P1x2kdA+R7QjTac0eYZv2
         tIhw==
X-Forwarded-Encrypted: i=1; AL+hErGG4NgfD4ece6hKVZZzMf5mbadbZzzLQqA8zkycEzfluHmE7Xu5AjxoR3bGZOpUdRS/j7/8T0PHcQ==@kvack.org
X-Gm-Message-State: AB4q+uGUAtc6zbkSv5yliUJP1X+aJhEOVSq0tg51vk5A/twtm9nByy49
	MMYkCvrl+P8Fmi3CWijgmR1IqFIkNTv4eFQ6fUmi8rTXJ1cLqDmlqNuWa3gQp0wVPsM=
X-Gm-Gg: AZFdTZcWfkEKLKZ22HISIp6kMpbt5G5dLREVnox4amynUMFqlXFqplCB5SkVFMzMirm
	YcAArzN7URyNHg8woWB1//A7z9dvTs05yrmMT8SByd2KFPCErETAhigPxvr+nDNSVnmD3qgXGZn
	rjjZKlmOkmBOV/RcjHNJtkvK7E1QE5fYdnWhwjwAoNfQhA1FZYAI3UsO6yCPAW4oT7hFfzCo/4k
	/R+39NsLRLhlXzRAy75DWKH8GXG8JpGDX8oONojfeuD5ITvL3EkN8c+V3usLyMipOO0Lj+qB1Yh
	1vZ4iW3UQhI8xiJ80zoFFqje+El3pWa7Xv5fe8HuU+5PsbAvXiSD0rQnOLiF1r6diZWAstF7TXx
	L0oD7negetp/KTz9ccLLnNCBwUD31n6t+xMFlrQltzNzoFUqkHyf/qc8dvbFGUoasXXSako89SN
	cO765QJWR8qtVlzuFOEitcIlmTJETbPL+sB4IQ7cM3Op8Ibq+aQj/atlfGriVk1lv9tB0E5tirS
	MV4OlacN/NZVRvXq5yFts8dK2xqJDa7udvzwJp2krxfwCsqPbxMg5wPqfPclw8lsaG3oSIfJa7G
	B7QmAA0NsD7bEkpnYNFpbSMoWVqieS7Rfv/mytEgfTueF5l331vvnzdOP/PVe6jMa+eH4AuGha+
	iR4r34x2tGjAkUUxoLQ88JCaeqFfLgJuS5NSt36kD42e4wBfEdYN/k9ogvfcqEgTCOXRB32SdtM
	Dyo1OTC2RG9tvJUWqR0bnS25SXKnmBQI1WuZNXgxoZiEHafJlC/OZZJaAPe1816QibJhdpkNjD6
	Lu8dJc/iXUV
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58192185e9.13.1797966140419;
        Tue, 22 Dec 2026 11:02:20 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21550164f8f.38.2026.12.22.11.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:17 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <ayrJOT_-Dg1dhoeH@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.13591868302091065676.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894484.2551658.13591868302091065676.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 6y4ij3yr4kw98bu3r5yco81sepo6wyzm
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AD0B220016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797966141-989709
X-HE-Meta: U2FsdGVkX18mr1v3a9496ZowtzhJk0IsgpyN9jmpf66o0/EmoEhFEqB1gAInJp3Yj9A/jrJ1awFRAoFluHUnjYkh6Hwyk/remyWeNC04KxSYFCQiCtESxv99tXmTz/AxFhM9ALK8xHTRDAtd3lkhMEtPlNcjO1k8XMh+ikr8u2rRPiZJQGqTBANtI7YxCQLMLwpfu7BR33VBOISLuFkDM0o8cEDqdK3u1b4tPmtE4IsImC8XL5prIb2/Y3SVuc4Mop1tdvrxRzVCu8kdjPVkC6yR4QpexBdbsFecQc8e6J+knISs0kJTPubN2R4XjZxBQj2gpPJqbilL5x64e8wbO5Lg9fiPSwm6TJTPFlxfd+vguUoCeWAf/PfunvMsPUEMdrRZzyhJBhYIqRowUN7nHfKQGjH+zJvirh+59HOXlkpe/UmU2kRwFnkgYJrqiJSYjENuD6nuAEfuQSs+TwsjK6UTmrOl/ZhpzNIp16E7vSiFmT323ZFDVPNxchI/u8uFb7fN5aMIn/0Y2Br1QcMNYpJHwqAzm0FXqpWpSSFii1M409Xaa4A6wh+DYDCGcd8w+C6jwwjyN7sgPE8Qsu2c7FFKmtaEZLgcX4bV4QgM/GNZMEYhusBRLxyGZAgrX0HowGR+aAM041OPw48JG770pyRAttIbye9kOgoXDfx9GN19PBdCtz6fQoaHrZlkciU0dkRzncvRKHdRlKaA8U60mR6VKjl8Djvse4xekPs5hYqCdngJXWnNYne/DJ62koXjHoLwo9MueFxMFV3QbqTh0IxVcIVtVoCZ/BQRq0IV9oDFFvcTyK/lA+EqstSlQip54ZRP6oU6VadVcKmGq+gyTPpC/kN2Ik8Gx6t4QhbYUEXGHzwWnBWQpccaW1Ph2VX1eVTaDa3Iidr/ftZse4yt3xL3V+nuJeQNtLO/pSNjyCLaQShIUvimGxN6HbQcIrpd6FqGE2A4TE/4HhxGhMQ
 lOddNmd2
 7q+dQbXRf3uWkLoRaqC70p8fMz2fu0e01Hfw7ENR3GhATDUIVluU4tlWziUWHaJg5xTnEO854EkxqhV7DLzD+eu/7wlu+coFeFq3ZHVrPQQBZMnp/IWF0El3E6xCDb78aTBqgOq2mMm8hkmuhHYc8JHj4MuXQq4WIO0GUTclv3696c82iY/LtxB3TZzTfmpASFpJX64gkIDmp1KCLUokIpNqISx9cDuBx93CtUUM9gG+jJsRbvKzpGc6e/2T7ZkpHl9XQuWM7eiSDz/mIh2G2xF2NdRVdMR5W3RzUYropk8hNN0/undjUSJPrUf0DIYX2rAslNh2z91IaUd65Hmh3g13UO8zMikcKgFbkWRfZjOXz9YltF6wysMn3fEp3sekqNj9IbvGSXX/QPuAEuVpY3LpVHhWBAVyWP3RPz0vfAXncq7dmHNGap/S9jT/O0+zbJPwXv1x2KY+yUIFkQoWInZM8Zz+ZpehraD0r2uL/TGYslzWEp+oc9eZIEN4L3Ko/13zXi6rw8lTmiaVRslg8yo5h/RcdAzliJthvzHw8iJoSsOwIAEk0zKxMesJI8bi2F2toW/OWQxKgt50xNF5kH4xr+JQP4vWBW8sR8O5LI4x0o8gO2LwYyUBzzXokseowTANysA4pRETj3d3eUsDWbrGWl1eUnI4pu01VcQERwaNck5E5Y6D6knGAyvnInXjYsIDb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>Sounds like we are spilling some implementation details, perhaps:

Thanks! That certainly reads better.

>We also have: early_init_dt_check_kho() and add_kho() that can fail and
>leave state as "none", we should add a helper to set failed states there
>as well.

Good catch, I missed those. I'll add a helper for them in v4.

>I would call from kho_init().

Sounds good, I guess then it will nevertheless have to go before the
kho_enable check, since kho/incoming/ should still report the handover when
this kernel has KHO disabled, but that should work fine.

Thanks!

Chris

