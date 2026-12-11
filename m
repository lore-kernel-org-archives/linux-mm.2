Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6643606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWGLoMlS
Received: by kanga.kvack.org (Postfix)
	id DDABA6B05B2; Thu, 10 Dec 2026 20:58:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8B5C6B05B3; Thu, 10 Dec 2026 20:58:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7A9B6B05B4; Thu, 10 Dec 2026 20:58:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 99B2D6B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:58:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 06A7E1608BB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:58:11 +0000 (UTC)
X-FDA: 85530041982.23.C4F652A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 663101C0012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:58:09 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hWGLoMlS;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796954289;
	b=QUB85aish1GHk6/4PfXwpM8hoif/LfK6x78qWH3Oacfph1VPw8OKXWK9Ty+xPotuI5keOW
	mz2cB+m105RV7/FzlTjpnVmQiab/ZoOE1mlw3HkwZZ8sl1FqIDvvgjSfkyAH47SD+PsWT/
	Gvl+0KMK9qR1YQL8qd3fMGlPkmNDnJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796954289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=;
	b=8l030QJvtUnKpOFNBfp73nhnP4qUWJ5G56BQi/GM7D3YYTlTTc9DeQWpOEouh4j/L82STP
	kvd/DlQqguftCIqmHb6U+LWLf48alFJssFv3mYoOYK+sUZtEDA4HJwxKdVx6yVXQqC1noa
	JFtkc/sBWAddjQI2Z0AIB0Lv5+xApDc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hWGLoMlS;
	spf=pass (imf18.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0B73618C1;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105011F0093B;
	Fri, 11 Dec 2026 01:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954288;
	bh=lR6yVqQYpyGlabnjLfOWdW4t5HX09tfL06n+5XiwZ5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hWGLoMlSRs+PsJvQ0zUgIY9yN9F4K4zdHYz5FvjxBdT2KD4h86JE1LploVurOCsl/
	 3JWavH2Biycd2Wox0iRgysX9iLZoJXil9mJArHieT1ZCcQ2qOfh+hKA8DlJZqQDq0w
	 2QrDt4uowzRyDq8RWipRG6WirOZKhmSWPidxTNPM6KXY1QFanrsqg6gVxC5X7HkBz/
	 RgiTTjfc/BE6KXkPfJT1pfEYj+Wv30iZD8gT31rlFyMlAI311RxW1mP3G2caAPeAFS
	 ub75qr5pMlXaS1RU2Pzb8OdmUdY1+Geb2Zai/UZVDxuQ3qh8khFLpkdImaejLIkIsn
	 lOtW7A4BfE/HA==
From: SJ Park <sj@kernel.org>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Thu, 10 Dec 2026 17:58:00 -0800
Message-ID: <20261211015801.93582-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 663101C0012
X-Stat-Signature: ifi7kgwot3dcw557px1pr84q44a88bgx
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796954289-263808
X-HE-Meta: U2FsdGVkX1+xDCekBCjs48PoFisQ7LmYBxUpn9q59bN2aHd6PZUHuycbLQxprcXAQ1QxwlanPDYB9Z/mNiMRcL6zIYFzNWEsJhCkhUuhYl4zqX7z3vyBsAy52mJ9uzZK72aKBdk0jqHty0aAl0itHQOo5YXH/aWWU0IR0vCMLWAurV/5QLLXe27e+wXjvtKu+wmXjlp8e7cseyaH4Ge7rQWWAOGopNnwEp5lgIXuFD1rnuBhTGmK0Nbm9dsoTvQ79erLNa5mZXT5Hy/Q53gjNMtBOQTMA3Sk20mvgxGabEq9DSVFHn5489g14xGPkGECQTttCnLwCdUzNGykDvmeezo5xdy66aNUyuL2iMkAm8vydfe7UVYM9J0kcI+oX18xsVPDU2t+407C0jNJ7yYzrYxDfYURQOKdNi73KPKXo4fa1cKyUV/NTpYsIwBnM8MQdhjDMapP1N4bJICiu9gCtxUn38Jaoap56m+z4W9dXYvxwE0jPqcS3EWIU1KMeZN/9AY421xwOWcJZGLMFs7PrBhlBIe9MwA2B3+IMpoaJeoCmAWn2uJ2JY0+VxfPH7HQbaGq8kw4mQuwJdz9zFwwK7ZbDQ497upQBX6LH4VJwev8BHjjZVQ6BxHFMKo57dvgxhwEjZXLR4oH03P4kOrHXl0YqIbafVLaNYKwVfVpJfNk21oBTRmb6oEqNfqNwemSxTm1jDjRN2/dTLirThWBzIXxs82Yf9wxnmoYfL8ozwwemU1oNBBInrNwmx/buQdi08Cnr5G4vle5jUGE4zzSVbIpdNzvodj/SStBnk1Qx9l/vembNLqrRVc/eet7+gWdHFX/XhHqIbT9Bw+T1azcEHQ9vowJ7NvladeToUUgRdxpJ9Zp7XbiQI9DMm02v+j/a0X365zrqds5yuqXVBLVT1SSxK7537eznxnh/7fC//uCv43x4nkhIn1lpP9+9N7rmuGKaYB7leCeiehQJWl
 klgjkGlQ
 xHqngEB4UAvbqCALUfOyRRE1Ym/EqeOhzK6HCtZqrxpdEUvFSZhYUpLbgFabxDLiij14RziwT4xBVYEn/ZTrjKoXPhRJw2Wit51IENytQn80ObYN+I1mglyZrs3R4DJbWmk7G0HJmJ2mJD4M6iudxY0GVE7BJYCgLGkh4QYBeNoY48YjGlrnNe4ID1QjJJiX0wkguM28xAe4fYu/lQYp/xs/B/RgoVMULyTOOY3Zj0NjTKGtEQY3jGheBaCvMGW3XpC3+Gfyt2DNxTfW7DRLNCoqmL6wAlo8XBzD5mo1nDGRQyhBV1HoavWnM7AQOB0MS+c1A76u5OWq7T7Nu0C/M8h6fXYlByfzr1BWvv/EdyGY7T2un6saJ54/hkza5GDJE4AhLi2RW5sI0bK9Ugc0AZgk3j3vo8swpgIbqCqO3IWXW0Gu5xf6d5oaPTeplcaeGpEf/GdieGqz4GgaYP9j2339+TnKK1/as0OGkur/7ABcAxH8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 14:13:52 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:

> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

