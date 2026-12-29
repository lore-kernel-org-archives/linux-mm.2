Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79522606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTkxGyuc
Received: by kanga.kvack.org (Postfix)
	id 6DE976B05BA; Tue, 29 Dec 2026 13:09:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63A6E6B05BB; Tue, 29 Dec 2026 13:09:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48E5A6B05BC; Tue, 29 Dec 2026 13:09:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1C8B66B05BA
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:10 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8C7A9A09E4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:09 +0000 (UTC)
X-FDA: 85597807218.27.E48AF54
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id C7145140019
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PTkxGyuc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567747;
	b=M8+jK8C/5WqhbnH1ZIxpl0mvC8Kt+myUxgfqMVW7hgMKC7ssi34/BdrdKAWilxI/Z8jvP6
	XkB5xRnyIu2+DZU/gnCaSA6z41O+abxyr39SF0Bn0kFVCDUzrFhBWYJW2cG7Qau1Wf34jt
	fqmAeLHsa90EPaZVuyHSvAn3PnFG/0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567747;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=myGLfOEtfRWlQEw0hu4x/XfAuaMUzs/4LXQh51iI7fA=;
	b=Lk/hQfvGSgs4oM7hwOeCt31Aw8yQTlehqJOGYtiF1BQDt9+fY1D46shvsCnMn+L5v3uprA
	2r3pnC1hCUtfeb1Z6Mnncp0ou8B9WJ2yYh8cphWWE9m7oyfzavMqPfBmv5cpdg0TLoZra9
	cJp7LJYw6F2MFbSK5mnXXaIyKztFxvc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PTkxGyuc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0B3384128C;
	Tue, 29 Dec 2026 18:09:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501E41F000DD;
	Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567746;
	bh=myGLfOEtfRWlQEw0hu4x/XfAuaMUzs/4LXQh51iI7fA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PTkxGyuc/QiPm1SeLP2W7GRKBI513yBQFGvXoZfpTFCtt2Q2wbN9elnEO6/YuWACd
	 eoVFaO1ofvnIeX5ekBG88QavqkrDQYhccQAoO+7hu5MSep7OZLZAB7t3P0FA3c9mNi
	 GTZhObqOfA2PjnNsRahsvVLmM7FJzDg4pWBTB2k5iVekzvGNohhc9nlRGKR0+kTvDg
	 1FSNZpC4/6iIa//ytNQsoaaGg1A2qOdNkBu7ptdrCmnEh+b1u5buSArD2TYUdHM7HL
	 7172Y9xSRgN8XY1ccUxfK+PhyV4wYj0BEWUlEi9RZ7pMy7lJBFM1Am+NIbqdnUdM5C
	 jTzC0rpZzToIw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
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
In-Reply-To: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772927.942462.1650507882808550183.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=584; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ppCdNxmtvRWYfpPE+TBCJZpwaDgX6dUTvrgLaNW9D60=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c101wAerUqzjPqvddQRDq5jzoxSWRAFLymK
 eaCpNTXTQqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NQAKCRC7dyhM23N6
 3m85D/4+M6kfUEg2HU0AbjYImuN/n9C+iHXQn0d3dvfDXEslet+61OmTBdkXlCZiGsPHCxOhGht
 zAAI+/J/jzRun5F1gNkGnSpe6d57FCG3+cRMnN+jgPi7BaDvk1maNTTzaLInKISD7xzuQXCyGx9
 PBetvBQPecXBchVygY1fwG0o6hCrZnIwQnFT9vqG9dtMCCnsw6oIyXFWXjbQ7QMTsL9AGTA3Vr4
 n1SO88ymX0uLz7S1eKytQ2pCtYJDYlwTrKyvzdwt6wc7GdzQsbCxsjfXXezSNVrNSVMurQh6tiJ
 HOgJzc5cVIGYBo5FM/mT5YCACMtasplkOM4DaoxOM+/+lFkCs5cX9DFJ+1iOaREJnR9NZdxV/M4
 YJjdNCEY5PpyFOFWddxQhP5LDmbTJ4akwvxyKTUL/lPmx4YURRMx31lj3/OjIfK6ag7FFWTlww4
 xj+s7IC7JlHHhOBcgqkRIvMR2RtD4cG5CVOn119md9DZptdxmHP7yETVgg/b25cRBQPNBQIr6RS
 9GeKzSuK93jsVIcwVoJOnAc/NCHfcPAa4hIhO1JHjrUxOAzdVH9vjZxhoLePjL1GeoSPzqmxumJ
 8hceiA91vWfuGziyUAYzQJ7mhUN8IJu8Um898whYXFEq7LCccO7AI7zwlkEwgmPNx1jyxuVKjyB
 K01aFexsjP48HCA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: 3dhz7ewzayj7g9nr7xg7hpapouahb48n
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C7145140019
X-Rspamd-Server: rspam07
X-HE-Tag: 1798567747-238472
X-HE-Meta: U2FsdGVkX1+bI3eqW1u9Robzl45Mm7kt4n9biVs2neMAdNib0aQr80lXgRmhTCrt8sacqXBs9EWonN8AjwcLG4ooxlebEdH6LrccwBf/2Npv/gGgNIMdbOxstpnQBq/qqTBKadU84xW3GEJ5wOTGBCc+bNvOvhtKoxzzSsQFWLV4cZROOvlvcxbe1l5WfQ3Jf4zL5Jkx9m0Ja5LqXM0g0FwGBMN+QWxsc8yVj3hEDzc25D7vCR+gldQoasuTHs0vAH+iaRJX1zd52MdFS6e9fciV8YJQXgXnZNJGZ0tUbI+QCRVpf0ySloYeXnZJN+2Rb8dRN97clmHNdds+X+BNf7M5WOudEcftd1jmVKsvjVp0wbUFGpypq1IQdui0nhsBmT/hEwKXSzVwGVB+Y9pCjLAaiECXT1CMdZWH+U+d5Eb0A4duGrurgNxB1f8xM1Sql2X9VlBIOrAt/Z7z4h9nMEP3dev5QK/uhDkedvbOXcY6KoTkFrmpxqk6O5vSKb94sTgX9bSTaIOKFVhrVQZg2gbN/04fTkkKo5iX3QJ37vT6FZ9+ibivfXHWs8scObDRGtVjGR8dikftpGHNQlH26eD3esPR4AOQlWZ6O6LLyixzs6bJ5B8Fdeg23Y8nZCkluK+4VrPz+nE0Z4XaXmnfGIiTbzJkcYH49Ip/Pv2ht3VNXVFy+SRaHUU8povkafumivGDuli4sghreoR88McFU8j1WxhKLIezAn64d7o4hvkm51eHUZSQZPfDzE0rHkr9nKK65HaMMVbpdbY3jgVL5pUimWvA2IUlqcRN8CH/oB4w9LHpkfX6fF3CUa/LkM8TGaXszHLW9EouLYTdePXnTMuF4XOQRuR7rFVv5QHad1nmlazJtOe/4PIWAhTPpjlPcy+BkzMljd7DktjII5DDBV4o7Yac1jZCWFPcbino7P2wgQaVQ0GJov24RiOOiSgZgkIqw+U7pUyfoOj/bOa
 hy8WWRn7
 biNxXkSJsu+cRaEPRfhV8DUwfYDVT09bf15qVIpn4Y6iwWQ0UT1KllgN55UlqCBbeNqj35z6ywyEm2Zlci1/kSHudHTAFV/n9pvL+a+d5SWyvJb+axuycPI5173gYBBMT65nJXgNjFyJBXKTGHX8OTJAisdsVQRQ1/HNjbsg4PWhSU/FDYjF8XT+JXPE8L6mvqidzLLxoUrLNoDbUolKSVWwGbhnkQmhWxooUn8iH/DxuK2IRQgEwrwdLJq7bD19rzNRXD7BbIBTWnaLXMQaaXaJbs5Cre2L/tqOjPC+4QOe0+Jan7K1B8DLU9wNPybGMX3prEHgLue6P+3Mns+JMIXzlX4D4Pm6vVhXdjUjA0jEcNImaAuGniQaMN5ehurpBL3v5LNB0oLDZSwQdv4P3+T5J/Z+jQEbuL5HinqoHyix0Z4OsqSVB4dfkmUQb6I8PnuiP+sE7Zz/F69316yawzCDi+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 16:20:58 +0000, Chris Down <chris@chrisdown.name> wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


