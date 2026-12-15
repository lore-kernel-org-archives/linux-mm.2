Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB2C9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYvObiHY
Received: by kanga.kvack.org (Postfix)
	id D25646B05BB; Tue, 15 Dec 2026 14:26:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCEC86B05C2; Tue, 15 Dec 2026 14:26:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B97266B05C3; Tue, 15 Dec 2026 14:26:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8E8626B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:26:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0D33FA0830
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:31 +0000 (UTC)
X-FDA: 85547198982.16.3C04134
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 28D432000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eYvObiHY;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362789;
	b=EqYIWppRskHO7JWLO0Fjp1fH+v4rliKXOgQp6hlJcYwpOM1R8mkPA+FL4INJGp1T/1NDaR
	IdLoGaj/82rykHHA4HcryRUFrFJnw5RUh9iRx75A3ff7tQUZaeaZaVmbVbfgPwqwnAcasc
	lL8ZQNGSDfU1yYMaFWRcAW5fTYgXoug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	b=uA2ptT463yO/mqICn69MgXCS1OiXd4rxAZ0mfqQfRMrRktGmTaawUHI1ixzmIapNFzJtpL
	GGSumEKowUcR8uAy3W1EH1FVwqalKVR1sRmzGMcFVgUx66MLfeAPUAxI2+rOglfUEnjxrV
	bVsUXtzeqZkVXCuQNv657qJ6XiV7gSI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eYvObiHY;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EED2D457D6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDED01F0156F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362787;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eYvObiHYb99K25jTKgYnPzARDouuuiA1CnSXcilqBIO2lTmKWsJU+JrvdRD3hsVB0
	 9B+ZGnV0hZAPldXgXf+g4D+SO9Vpx1PCiztsDcbJrzXBZwNH9sGkYx/j21MWpy0KBJ
	 AbF4sTdBDX4W0ujkP+8Ne5bpDSWyQbvnLq+5pYgvFYtqkg/J17CcZiI5RqoG22482R
	 HASLYfxg5rEk7QNNl2XUFZPq3b7nqVam14C5n0K6BcHZWHfKuwh20wzZqbjh58GSLL
	 v0fsB4q+LzGNs+gSg3DtgmfFffqOVZRG5y2e2Uf/CDCFJHrSrihg8lbNcfHnG1r04q
	 tTRpvDcljYF0Q==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c530a7692bcso172335566b.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGtf30aaNJXN35TjCXmxetlPcM6Zd1OYL8WjXQITVLL7h+2vC1+7haHA9rMqRvJD7SP5xC81JGbA==@kvack.org
X-Gm-Message-State: AB4q+uEmdEgCU3lh4ixuNZPF8cQ55Yuxr6eWPRsqiFGQO/1Dl7oEA7Bz
	C8hV7OFJElW1R1VmG8d+xyIeYZbdYghLIsfMriWijXYMl6cBbuT3j2T/IyqkarTGr97pcJmJYHa
	taonRCGB/gIbIyF89Qeg6zHB5GHpAkVs=
X-Received: by 2002:a17:907:8e98:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c566e5ba2c3mr46753566b.43.1797362786763; Tue, 15 Dec 2026
 11:26:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 11:26:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
X-Gm-Features: Aa3M54pXb5C0vMde7S0vzFoTkZFw6bh4_SbvpQ4JQrYfcIEKEiaGY00a7VrtbW4
Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 28D432000C
X-Stat-Signature: emhd7wcsms9drzgmc5wmo3keawmuyab9
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797362788-448894
X-HE-Meta: U2FsdGVkX1/ub5j+c8TzLtj1UBlHkXirEo6aBltAdta61r2d86/EngAW81wzvZVtgBHPOTw4quPWs/pldR7UmXYXb/q64iMxHFqrQHpn8uMbcn8H5eOVVc0YTM5fh2tTbB8MOL7t973QfUYjcajrKhw2CfmvbvpdcVnUJl59v8t7NSWEyVAhuqIXWMmSPUKoJBk2OfKhKFTpwLC1hp8e6G3T/Nb329r8m17DVh7lqc7qNJ+A8gE8uMfDe6EvWjETj4Rll/BvDY/nwb6pP/x/KyCXfbSVRBeaGvt7r2uyRDt9zBrA5vFaQXnNlyqIbqdeivXk1CO7wqpmA9w74lnx83V4LvoPunSmoTzy3uJwsf9lJ9s0LuEyMx3C36Zdr2aAklvoquD1/4u4067x7H5G+lh43PvakDKtHGMOOt8NJBkE03Y694j5a0dL0eNyS6bvg7++9r5B373CEZIflu3/IZbUFzgfyu6OZovQENTmUDa8vE+pnwAzQRUFNxR5lN+8541kHUQLVxwac+fc0HvWv6bYBQvmjsO/cxI5D3c21sa3pzLyiCINhISP6xUothlI0Txw0Q4BKvRGfgw5O/A5y32MPipemrwpKZnR2uUEUuJGxwR7K6CUffzCQ4c2hO0OanfxSvAwinsz79xYRnYmkEV+W5qctwhU4+BU7HFSMAzn8ROTmDFMO/iX01L8/1iTo3P7LlSQnO3vpP38Qd+VtIjS1j0BpEh7fCdKp9UPFPSV4Q8QOOKiSrrOmMQDOakJ3LuJFEx2i3kKXuUQXngO8NSq0fHEuHMTt7vvIwKqFRWUcCGk2LJeDvyGjpu8Ns9eInmSFkg+zpQH52wVhMvKx/sNPJwQLCwFxQ8d2k8b/3bh8dZTczSjrON3AeCxpEnZ93b/YWb496A4Ejo7jn3B+jfQUtsJTOtB3v+aYZjlEHZdicM5SxalV2IZCfs9ewifm53NKgB7TIMzU4KyBdj
 f0kbB+Sc
 HqS9wkSlMdqOfCT8B4cdbBh3jtPofofjNMitlQ2ZUHys1vR1iUocb8KybWmkPqE9TEFMkn0mBboIVd3gnFWGpy+JVIX5Y4gA7YVTFQAyFpafzHSjDGgZq6KMVIZ0KZcnViW1lBtyeW4mpsNieegR0e5p35lKeP64iricSYlCO/CHPGlXg6plwJzY9ruNNNGvtiPP/6LwVxtjyiwMiJRNEFJS2/STYHXqSk4uVZATjIiFoDCYcTiDDwsgST94yNdRimDuAZZWk/wWtXSw3e/RE6tZlYURTww0f8f1cUYp7TP+EP6DTYSsBIXTxDqc/s5a2kJcGfs2eNsXL0+Ecb2hFxyBGwljfVbXpRIctoNvtzE/pbAlLhVogyyxeQUMUguwffFYacp94SBERtvK8Rt0Ma8F+0SrCFxDYX0HVxaoeyijsit0m11X1RQWTjLRrPg+HUy8BUhX5doqxwdXz2Zdtkotv8JS2zhM40fRPUHq6QdIWh8h/k6OjkH3+BnFxWAmJFdc6C+Spe5JN7/NQophxkBsAfg+H47mrm+mJFCDVoZTtPF+KvMmhaIZ0EMQUZ7mWntDIjDgd0Fz7dUDGsR7zCG9F/Y7p6LtKdOpF+CpqFU/MfsFS+FnsAWzd3n28GtzvTppv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

In case it wasn't clear, my NACK still stands, and will remain
standing until the feedback I have given in previous versions is
properly addressed. Sending a new version after a NACK without a
response or any attempt to actually address it is.. a choice.

