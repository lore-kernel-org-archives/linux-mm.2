Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC9AF606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlqIZJDT
Received: by kanga.kvack.org (Postfix)
	id A13116B05B9; Tue, 29 Dec 2026 13:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 996016B05BA; Tue, 29 Dec 2026 13:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 883CB6B05BB; Tue, 29 Dec 2026 13:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 18C0E6B05B9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7A6D6A8401
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:07 +0000 (UTC)
X-FDA: 85597807134.18.1DA8F6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id C058E1C0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlqIZJDT;
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567745;
	b=3Sfrwo3KqkLsT/poFJTm/0jV68L6Jm/RHECtOrP7awo8qWLshzz5zXhQSZmxC+quLs4zww
	5T/x8tkR5u1BrRXqK3hTlwicYgbj86GQ1ar/crkezjAKxODf0eFb4NNWGvz1Z9LJTzIy6I
	WEvCAljNo3TMDTTOA0KcuzqKY+RFRnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pXcAyRTrQl6HwRm5Q8zp+PoMqXC8RGFCNQ59541j/gw=;
	b=wved3sA41+wFwdTo0xqBRuieTny3W2cympyX4R46LjytQ0f5m1pMKKkLp2heq4HBckKrCN
	rb/Yt6Y2o5aW5Xe/Z/l3yUQeC80k65URMrxgysZsYdveEm/P6oSOCGSdz21Ft5AU4/xo85
	xBNm64vz+eF4PVOXPzTXDXpoDEJ4ECE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VlqIZJDT;
	spf=pass (imf20.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62BD361446;
	Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8072C1F000E8;
	Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567745;
	bh=pXcAyRTrQl6HwRm5Q8zp+PoMqXC8RGFCNQ59541j/gw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VlqIZJDT/d5FRcRhIg5Tz+3UrsHnVTCF77nd7Viw6xpOBG+qOPXFyet8usZF2oaIY
	 AuQhE4+BSe57NUCusBgymcpu1gPP1GO8xMsQUU1m5iRr5lVVmMzAbr1V0yWGI8fl9k
	 kDNDJ9Oihx9uKkEQBC0vSrSeAAPOsp/SIlGuTxwkUaFaArymPQpOVLwUsj/8oOhmto
	 RyfQUeh1TH5tc6RH+3r2I6M1HvU5XAI+bRxiv3ovdeqru1QqzMew+ICxGpOOzocqkT
	 ba+I677jJulTF+8AdsmdPZoSZuvEtnwuqRmkH9bNhRkZE6vkBEttLghvZSCHtw2gbb
	 lDZU9f7fif3gA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772926.942462.7419849255229414938.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=442; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=C4eEmZZ1Sobe1KuT9NumQzHG7KJG4FFwsXV1u4UAzCE=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c0Ch3oed+yRAOxDwSqXSShGBgLlr+pcFg4u
 OU5aipATvCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NAAKCRC7dyhM23N6
 3r+AD/wJLqFSjZcRZ1Q/vk4YuaP03u0EUcUzzv/bXYhi2whbeC/AclMmiR+BRJLBGQb84KbnGvf
 JK2P0e3TSOuRCJOkr32Bv6gtn4ivl5JEVx6U1evkT+RyRFDyxZ/7O2zCxxWUs+kO9+Sqw0nkhi6
 P2Nugh/KANBf0ThIGAY5zIV+XwP/GBPwsHJsyrJCIS1CtisYYk6qKdpg+sk77UIKFz+PmVxSBEt
 uQ8t9opvUUNETr77kx8ZD4oeWzSiGWffPAS4BwnHYLkp3+Ey8tdp96aflVLuCQAWPH0DGh6lHvw
 a+p/QrjXpwhXX2HEpruJJyveehZXYhUnpXJ2UkBRn4dD848l2XXFByyTA9J0YPebvXHCprufA11
 SlxqTbdJKD58l/gzTaXMocndXE6Kk1IuzsNTqmIIwybYR01+ynJNalWMa8uwHCWWp+iWmqk9C5D
 uyq4hqOaTzvqog7bq9/ZHEbRqN/HBxgxRxvo2a6MYIkTahMdOnS/aBjwvXntn7vFnyAUV+9dBnk
 P1/bBiswdDJ5IHDreY93ssiTi3GVqfY9cgVFif0eTdK5T5xuh6UqNSZa3AIasVNk2++xzD66cdQ
 ACK817JsMYiYNn5SMQgHWnqigX/oLT5yoxwLqIYtkJ6nL0ei5+EQGLBdsAaEoeBrdAfMwtcq325
 Fczk7aYGVXO0t4g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C058E1C0005
X-Stat-Signature: wru8bhqsosmhp9ednkgd7r8thmp4xdcg
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567745-505670
X-HE-Meta: U2FsdGVkX18X4C4IYtoVrh3YpUp/fiGsHo0/2My5zIhZuI7lKG5Op5/hjpnM0lNCERjzTCLy4aOAJ/0q+/eLRY2nLdKRh8FcWca35dfVSmAsYMfkXd1Sh7Pq12PTj2ihSECdGC8ld40VH31keKpXKSy5a7FpWrpKzXKxU3wOtZ81OoqitVrbfoMJEdYQ3+hEhaF2CaaQspL81EIUxX2YgGdY+/mn8ehsNlSAlOMnslXTDS1X+j2CL5GDqcNclUNOX1TUgUxu47DQF7QIX/3P6zNGVQ24AyYhSBBqXaAw3a/RjWgapo64pQkj7f1jTMjXgbHKe+blhIOwDf6XQkVttqaP326AB0E68KXzbRvRvLYjMGBi3YgBEOn/X0kI+M2HWT1hnhjX/68FzYfCddThG6SJ80SxBYmgNQuPkm4A2MrWhAMuSPIStPxc2qQ09h5gIeFaax/Lyand/v/wGTr4oeeC+8YLRojCh3wRwGOH0R6w/52wPvqiUTNddZVd1XONDRj5y9EiyQHjUeygyA7a6b16K2qZZMU6qeWrJuk+pXcxCMjiPN9F3GFEMrYB3FYRMcKFNhnvojxOCy858FN3rvwM/CZv5HEl/FwOqUvEuJYQDJ6WNSHQcF12CMfShX+tRuaMPRQhUJnqWK/MQJTgcckcg3PEthq5V2O8CtqB3Tc07NBDktUHPHQx1Bpfy2hg6QNa7RZg2EaniYww0Pni3/aqg0awTeImRni+iEJjo6qjJlw2JwdbJ0zWC/S7dh350ieZif9cZ98rw9qQvlRd+aUKQNgRdZkd72DeJnabLkdLyO0IKHW1i/m+kryW5NOowut3Iz1yly9HpjsUT2yV4i5OU9HcKMjbFv3aa49jQJp1qbiI7hk/TA+Ic3hpSkY7ObeVsMrWwXvDagatgdbaeyxDH4f/+1DeutFxNMXFBtpc9xFoBQYKyHBkLUwXjTQsPlPmD2Fisd08rGadEPU
 Ky6/Yi1Y
 piUPZmL2KOgVS/h+pBTzu889JKBP3B2XX0FWmSbyq3iBgP9WruowsyAvx1ALKAqNB1ZOQs5AgoLx6V1qZq0RFNsaZdnScZii4C4RYe2xP5TkPyWltfr6ijwhjh3V0l73eaM3O7NSBvtzj/vRN6sPpGcd1WICEFmshSc8vmb77KIxhjw38h6tz6IdpzjsJ2hTXfvo+D/r1kU2ZS+21yrkzpD1mMZyyg1XdqArKZwcrRyHpXlytoKS2Rj9Oa6YOGnuBzwg/lVYUDl2V/P4jmxFOeupRFZoc4a4pAnxPWlw6e9FxwXHElxNqqxEgcnLJsI12xZeK89x076LkNjpIKyzG4+WD+j77k/I2+VSQkrRpueQKutBbpikBEN4WrK9uv/Rk/61ipG+0nB25OIGH0xEd7WZZc/LscxEjGEHPYh+g39lDOGITldNF5QzGN+z1S8mTOnRFUjNlv4iXkXrJwujHdKWDhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:53 +0000, Chris Down <chris@chrisdown.name> wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


