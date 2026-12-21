Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA03D606A330
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VshAJsUz
Received: by kanga.kvack.org (Postfix)
	id 783F86B05B8; Mon, 21 Dec 2026 16:36:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 70DD66B05B9; Mon, 21 Dec 2026 16:36:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AE9C6B05BA; Mon, 21 Dec 2026 16:36:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2DC656B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:36:07 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 92D0BC0B5A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:36:01 +0000 (UTC)
X-FDA: 85569298122.22.9F96A57
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id C71EE18001B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VshAJsUz;
	spf=pass (imf24.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888959;
	b=MbGbVoXbgzWw9P9HWIh7ECzy8PLzHXDxYlAMQ9uvdrhkQtVXWiXFQn8IjMPiwDnkxCZqzO
	3HHdoN3XDVLz6MQQR7dZ7oMj03qFJ2UY+0YQzkx0HULj0m/VX7e1sePXMO72VY/PFgQU+S
	5S25XK1T2M3XLyYf6oOsrl9DT9nKgKE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5e9Pvp++7afA6xG83JdAasa7bp87HXgsg6Oq2n8OIM0=;
	b=C9Q89t1Fwvy7vkf6BClWUTgzlTA95XVhGT9lJ+6g/nEggN73WafuYHbKy7rtW39gydzs75
	+YppLr0pdDdz/120OoW1l3Nti7wJ33tSZFbjSMC3xMnIhXuPNNmW18BpuAm2B7rTGsB2XA
	Om7EyKnQMN3oZxa7yYFF9JgqjN7TJU8=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VshAJsUz;
	spf=pass (imf24.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 604C961946;
	Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A8A1F00AE9;
	Mon, 21 Dec 2026 21:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888959;
	bh=5e9Pvp++7afA6xG83JdAasa7bp87HXgsg6Oq2n8OIM0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VshAJsUzfRkSjLzicR2JO7tUM1C0lUnbcqkl7tZgOo3SuN8SsRpPtn1gt7PY5nAz4
	 BH/pvWt7fuCPB5b9Mn77896M+APpC9FJLEQZSduIXzwQutdc+7/YTRR4lz8vZiUFA5
	 mm1z4mAGaN70FhaM2lq1KLur8s6GuQgM5ASKW4gLIuFLzDaFHJvWCflr2UDbOggT7I
	 ZAOqadni0+yTNxZVug9nc0uzUI53FN6YQARZtYZUDjSqq+volGdwxPuexPIqLD0x56
	 baq/r+U4OBA1zMyyHXoNosJS3c3n8PDYxnJOpi6SdFshE3gHrI1wVKdMfSN3jfsI3S
	 9AUh0BcozG8qA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894485.2551658.2885307550032897299.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=442; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=XVZMJZjLxVD0AFDvk98zIi4Clevjz5LB5VQZsL+jX7Q=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu1S7Mds160jkgAS8sGrsH1VAHWo5e0JGTSQ
 QDqE9czNhqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtQAKCRC7dyhM23N6
 3kkED/oDCEtxecRrrGZAJBF6NBwaq5v9+ef7SYWT0Vfb9Hp/O1weZ65Me1IXCB37bdOkMqb7XbX
 dMa10LKIXGNUlAIQT1ZTxmZF/9m/aDgcfpbeaDmwSU79WaF9XjyTLrB1LdHfddt8C9ZtKNyJcGz
 qZn6oHHACTulLG95DhCYIVCG3idpiQWVSvtT6SEAvKWZ19IQExEHn9E1eThJwkFmM2FWtlhPggF
 3rmeUY5C6VtsBrONL6wdZbM6+WAponcpwbyxbKWpUX6QTDGtxy5kImkmF+r5xaGmPJXOVuPZRYs
 y+H4aUyZZYqeW5dWouqdqRsvUoiR0irhZd6Yc7+daeeov4bhrYRFGzgVgslV+Bwn2IO55rYUsME
 WFzTRNM+fXka+uaWb4bTybcTzhYCveHPOkt4rOmVZXGyiLPatbFAx6oP6dBPxdzUjgHboTiufmX
 /S9z8tZNY1BIncspkaD5DHDVv5qUve6Wg9VxFOV4TVDRRgf2kLk+e9gz1FFmW80XQmCtISIHH5o
 16u/t+EZcMJm2HbMHfiX35JBNLO02uTl2E59XgTqj/s2CvJl6afWTDxwYvTdya1uGy3FR41QDWg
 wnqoKXy6WHxIsfKwz1vigBAw6Lgx5+NheIl3I257FhMiBpUXLuzJL3DMgGjbZlEzAPGFUepWVMZ
 83cFEPSYAB1aZng==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C71EE18001B
X-Stat-Signature: 3bz9ywjuggtxdnbtgk7nkdbh1x9ufzb5
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888959-74300
X-HE-Meta: U2FsdGVkX18O5fLeqcDfqjp6W5YcJ2i0qyVgskTU++mRronQKaoVZoeYikStpiUSr9pFLRP6oo6enF1EfFYcC/8hh7QaJnhirvrnM2SaY2LwwCnQJa1UiuLlS4t5EQ3UYrZc6u35wdVUPSxB2zGc7q8SHkM4tKEWwEyrA03JHn41X+nc9YC2uI3ovuYBx+7OWwy4whITTdUd6Kn3pxV9h93Kzs4sec37bFm0DuEQkKf8/npszjMwCR9UbyKHtk5x2hc9OxBPk8DEbzX4RA+MSsA1wGz26vmn9E3nUGaJeWhWGhoLBW/74lkBNbuE5YgHoYfcrs8gauiSgIrNLL2AvVMA7isUI2EaWcc+yOrR8lOt5mU/yiLH6jUPZzQSEgVY7N3ZoJE+6tJ4jy7W8hwbRm/csFBpKtqeY9OEPHc7ykHEyGkbqiVvA38lP9tzhyLIFtUs1vZv29Nj0Wpyu9rSkowuUJpc7Znj5pPRjGsDOTjxoLCC3HCG1zsPyT8ehNX+Hn39KjfmZGZXHQynghroSUtjZzwRSiPoQF5rHh4yQIe+W54d51RXh5cyQYxupgd8Cs4chjz0soaKX3GAGSJeyy7GORhD12PTIRm8VsrPumyKU9jJuULB4ct9gFRqRE+QkiwXrlnSO8GwSIJih+6QULx378hfrwtp78s21vWsrBmv1f74nc95LTXso1FNezx4acDs2/poB1UnXFN93zVw3UQtmUcJ6Ioqjw2/Yo5Dbrx3WsF0GRt6KO3dDu+KW7viTWt3T1ePiwxNhLATRs9caCslinEzIcXbg3hzt9uc0V4d+YFpnf1XHV8OU+nyOimswLnydLAkeFrkriEM56AHniLzDOjCZn286lfNgyf9IoV/FqFHQF+OnxwSoh8PjGP6nwJ8prZPcysVXcuPtTybnAfjYN+B1wDWzBUmVWAqzwEKYijxKCchuGBjlDyt9PKSu/EyQ6YLyMftmC8RTnI
 SDzqDXS0
 A3cTKF2dQCN7+PLfwaIeVwPqKfjc5Qm3FAzcB4gEOwYkpKH1X0cEeM19KyrmNZqwzp9cRNuO1Fj22mbXdVtWNSPVLsbGCEyDPLRl2TexIN6aik28mX8dwlIX3RLThXZpSrlXL5Zx76pZRLfzIDC8GgT21c9VTFgc29io4qxloogFqmVVDaeWl8cGzVpvqJQHSfSSjqAftTHZne520ln9LvaIropcEzckXmUipTDyjcFatVUczSU8hu33m6hBEcLhYtLKP5KDZVkA8ZB9Xk7tosbIrsrhOZ5YUJAp+V7a5WuYflGyiFtYVW9CQTjs8/0sSJTyz/egdhZeORKVmKyIh7NlAhSwUTaqxPc++IDRpL8TIfB3HR6XXDVwhivhkuHIVqYC2PNdC1dXqqx73tKtS3JDJqn1HWAp8otg8cT0JU60cz+qi5JFBGXlCz5hbWN0sDzdn6rz2lFRT1six37SO+xz4Ng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 13:41:35 -0800, Chris Down <chris@chrisdown.name> wrote:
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


