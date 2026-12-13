Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B84C1606A33A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoHXVxMi
Received: by kanga.kvack.org (Postfix)
	id CE6C86B05B6; Sun, 13 Dec 2026 05:39:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C97466B05B7; Sun, 13 Dec 2026 05:39:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAD666B05B8; Sun, 13 Dec 2026 05:39:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8D3776B05B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:39:08 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E8F04120DA3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:07 +0000 (UTC)
X-FDA: 85538612334.28.8F75F85
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4D5BCC0004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:39:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KoHXVxMi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158346;
	b=KN3L93zIvg9NcmcLN6R/z+sKNSwpSqoZeP/TlhhxW9/WfQi2/oB9HnFTBIOU8jy+xw10xH
	09n9qDRwRN+a4JqQ72fvbh/AOdgNIOA/IqzXomcKm9d6oWLI79pJ03xf801aq2PN5l+i3j
	08Y+YwIPYZktfcBzHt9ebt66GkiLDNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=;
	b=g31cmZBHpLVUjlAfCOXfrVTUlaXf+jvgu5DqfSjmjkLhNf+KBWQLmOzX2NZB4ZPFU49xLj
	T/CGHkK4Tecq979ap7cjy8iTBgq3kDlsz7irsghlMVyOjp2JtQRDiQDE0IjeHo3nYs0Ccu
	aOcUiLhXL1ogh2kC57evSLmx855Eixc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KoHXVxMi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD3AF4352A;
	Sun, 13 Dec 2026 10:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D202B1F00936;
	Sun, 13 Dec 2026 10:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158345;
	bh=+1cCyQnIQIBqtI1GDwavf4QDQJugx2t3R5R5V299eP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoHXVxMiJXqx9pB+f8RrfBbZOf7DQOYLT1d6KOmc8Xcvwkilvqe4FGI4JhJ5m0kFi
	 XVMuXwgGEGB6Lqyg/o6jHF+IyYvc2yksXOk+hm5RmdYoLsKE5VOvcbBP2DvM0J7pTq
	 NCAy05GmNRYz5jixK5gmFLyFiqMW0SUJPE5sQ76jwUoAx/u4YoFVHGOnRdQyRjToZV
	 MNmYM9GkN/2qOtkEfYpdsESL1VLI/FJYaXtsuBt83onNcx3vn5KQZV5xIHvz6vJdkX
	 k/P2C6s5IlwQ8GMJ+TsHoexOfPIR8bVPucJ5/cFSmEj0Y0ZYl6CRCsHMsl9Ba6CpTG
	 ZOT1zlRIPnppA==
From: Mike Rapoport <rppt@kernel.org>
To: kexec@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
Date: Sun, 13 Dec 2026 12:38:53 +0200
Message-ID: <179715832013.737179.15516626057112553256.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4D5BCC0004
X-Stat-Signature: 7z517gdio49nks585qtjnc6jiz7ii3io
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797158346-200249
X-HE-Meta: U2FsdGVkX1+k/V70RzmvT6tHZTPMeGedo1IVV14Fl59v5wbPbz8335FcrcHlIxtAo4kzyBJZVJl9vhrHfT3agBaHsAIYAVjNgme1F/9uuyhje2snrhXTR7oIWxZurGqUqAsowAecpavTKZZTqaTs696UvWQqKQND2sjiWODHGp5e64DtuTP4GgX/pgrfDTzr6ZVxShrJWLogpHfUeJtPX6YoLSDniS+TpU3xa7yrk+kkOvfy0jzHEQB1gwTv2uxTwS9dUYEBOkKKqYrzyXI/2RVBXyUv/sk0+gbkvzhaNKmqE2lYx2i+xoTlLsVd+l7L8JgmR4aGkH7sZzjMVwwa8suygFMGhqwyRHDMdVrul6nni2Sr5Dwh6Jw/RI7Jv6kntMs3f1Ujk7aqeJHY1OdVvjDZoCWXw+JhEzu8TfWnRB1+M28OUE/m/M2SUvsodlxpl5x2SInR6iiALRGqFxq/HIVhuTAMzIr08DZmIkKAouC3G5gwt+k7Af5o/ExyRCgTm4VE+LauMmGcebe58133Jaxc13BKJlSZXNOZrCDZ6G14aVK+J2Vbt0+8IpdkrqbAAS+rUraDY0Qtjx5Bjd6vNTQdZAZJxdd5MH3gxNlRTO2LYi2dhVOSWd/q+XzwpfxQ3DMH0CBkxP0vrlIoMVpfRiE5a5vyctmhjAEqI1b6045dYq6p4/+KGtsBOfdDaa/Qt8nPLe8nD+SUwehTX+BLfD7Fycv+iBsWmWOjRm/EmeAS8u9ELZ7alGOMcubwxWgDE00dYEf4Fdt8Qgw4bdBbKULYZiYOwaRrepatvX/+OTHIL9/3t5zcSQsbBFQhpn72gXIoa2nWFbXDKrXzV10eeUT1MwA3gpwfROr2OEVykc4Udl40AAhuY5Tuc4qJwxmWVFQyoPD9QSgLO479QTsTwhQLHjY8AYoNTEVzSMjRzkgnehLXaLjFAaL9s9pEebbV693Wqq2RYqa6IyZjdwi
 L73dn1/g
 Rcng4vvhg9eeb2MEwjOIHJuzYoCKyfH0T6gt262trUvh7N+4OYZDP8EzAJoN7Wj1zNkMsFypDBw6zZPoDbTt03ldGf5sKhgif41AkM6I+7NQ7LU10BoilNAjuHl9i2FJTQXWtzaUbHw5abyy/9fsvovv3wVCLo+CwQTRB2ygOSf3QZIBa5FwW8BfVvwl3YRYy8/+vdL7kjlHVJxZm/ll+VULMBtcezwAiiggoZzhIXQIonwfY0ezQtSN4CYtmKp26ka/vK7EtZ7Fkx1Kig3kDjo/qYuL5rtt7zwrniw9xMuqzJ7LepwW1S3FSAEU/44AMt1xBquw5VIPwfiVjXa7MLSLS1k2dcvOcSaQ1MGHZxv0im8HrVpqVTh+VNDk6YdYPbRdXikPXjfWJZsrdclyHh8Yw8lZEo9MYivCUZCG5LSvdfMjn01NznXTKdRC1+ktNfdlzEbNInlVWZbEp4bfxVKN4EQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 10 Dec 2026 14:13:52 +0200, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] kho: clarify that KHO is an expert feature
      commit: 65d11c668aa43cb4f0d4f336b39998ca2c365b75

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


